import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/core/constant/game_phase.dart';
import 'package:policy_card_battle/core/mixin/loading_mixin.dart';
import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/features/battle/repository/ai_strategy_repository.dart';
import 'package:policy_card_battle/features/battle/repository/battle_logic_repository.dart';
import 'package:policy_card_battle/features/battle/state/battle_state.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/event/entity/event_choice_info.dart';
import 'package:policy_card_battle/features/event/repository/event_master_data.dart';

part 'game_controller.g.dart';

@riverpod
class GameController extends _$GameController with LoadingMixin<BattleState> {
  final _battleLogic = const BattleLogicRepository();
  final _aiStrategy = const AiStrategyRepository();

  @override
  Future<BattleState> build() async {
    return const BattleState();
  }

  Future<void> startBattle({
    required List<CardInfo> playerDeckCards,
    required AiDifficulty difficulty,
  }) async {
    Logger.info('Starting battle with difficulty: ${difficulty.label}');

    final playerState = _battleLogic.initializeBattle(playerDeckCards);
    final aiDeckCards = _aiStrategy.buildAiDeck();
    final aiState = _battleLogic.initializeBattle(aiDeckCards);

    state = AsyncValue.data(
      BattleState(
        playerState: playerState,
        aiState: aiState,
        difficulty: difficulty,
        currentPhase: GamePhase.drawPhase,
        battleLog: ['バトル開始！'],
      ),
    );

    await _executeDrawPhase();
  }

  Future<void> _executeDrawPhase() async {
    final current = await future;
    Logger.info('Turn ${current.currentTurn}: Draw Phase');

    var playerState = current.playerState.copyWith(actionPoints: 3);
    var aiState = current.aiState.copyWith(actionPoints: 3);

    playerState = _battleLogic.drawCards(playerState);
    aiState = _battleLogic.drawCards(aiState);

    state = AsyncValue.data(
      current.copyWith(
        playerState: playerState,
        aiState: aiState,
        currentPhase: GamePhase.actionPhase,
        isPlayerTurn: true,
        battleLog: [
          ...current.battleLog,
          'ターン${current.currentTurn}: カードをドローしました',
        ],
      ),
    );
  }

  Future<void> playCard(CardInfo card) async {
    final current = await future;
    if (current.currentPhase != GamePhase.actionPhase || !current.isPlayerTurn) {
      return;
    }
    if (card.actionCost > current.playerState.actionPoints) return;

    final result = _battleLogic.applyCardEffects(current.playerState, card);

    state = AsyncValue.data(
      current.copyWith(
        playerState: result.playerState,
        battleLog: [
          ...current.battleLog,
          '${card.name}をプレイ！',
        ],
      ),
    );
  }

  Future<void> endPlayerTurn() async {
    final current = await future;

    // Process active effects for player
    var playerState = _battleLogic.processActiveEffects(current.playerState);

    state = AsyncValue.data(
      current.copyWith(
        playerState: playerState,
        currentPhase: GamePhase.effectPhase,
        isPlayerTurn: false,
        battleLog: [...current.battleLog, 'プレイヤーのターン終了'],
      ),
    );

    // AI turn
    await _executeAiTurn();
  }

  Future<void> _executeAiTurn() async {
    final current = await future;
    Logger.info('AI Turn');

    var aiState = current.aiState;
    final cardsToPlay = _aiStrategy.selectCardsToPlay(
      aiState,
      current.difficulty,
    );

    final logs = <String>[];
    for (final card in cardsToPlay) {
      if (card.actionCost <= aiState.actionPoints) {
        final result = _battleLogic.applyCardEffects(aiState, card);
        aiState = result.playerState;
        logs.add('AIが${card.name}をプレイ');
      }
    }

    // Process active effects for AI
    aiState = _battleLogic.processActiveEffects(aiState);

    state = AsyncValue.data(
      current.copyWith(
        aiState: aiState,
        battleLog: [...current.battleLog, ...logs, 'AIのターン終了'],
      ),
    );

    // Check for event
    if (current.isEventTurn) {
      await _executeEventPhase();
    } else {
      await _executeEndPhase();
    }
  }

  Future<void> _executeEventPhase() async {
    final current = await future;
    Logger.info('Event Phase');

    final events = EventMasterData.allEvents;
    final event = events[Random().nextInt(events.length)];

    state = AsyncValue.data(
      current.copyWith(
        currentPhase: GamePhase.eventPhase,
        currentEvent: event,
        battleLog: [...current.battleLog, 'イベント発生: ${event.name}'],
      ),
    );
  }

  Future<void> selectEventChoice(EventChoiceInfo choice) async {
    final current = await future;
    if (current.currentEvent == null) return;

    var playerStats = current.playerState.stats.applyEffects(choice.effects);
    // AI also affected (randomly picks a choice)
    final aiChoice = Random().nextBool()
        ? current.currentEvent!.choiceA
        : current.currentEvent!.choiceB;
    var aiStats = current.aiState.stats.applyEffects(aiChoice.effects);

    state = AsyncValue.data(
      current.copyWith(
        playerState: current.playerState.copyWith(stats: playerStats),
        aiState: current.aiState.copyWith(stats: aiStats),
        currentEvent: null,
        battleLog: [
          ...current.battleLog,
          '${choice.label}を選択',
        ],
      ),
    );

    await _executeEndPhase();
  }

  Future<void> _executeEndPhase() async {
    final current = await future;
    Logger.info('End Phase - Turn ${current.currentTurn}');

    final battleResult = _battleLogic.checkBattleEnd(
      playerState: current.playerState,
      aiState: current.aiState,
      currentTurn: current.currentTurn,
      maxTurns: current.maxTurns,
    );

    if (battleResult != null) {
      state = AsyncValue.data(
        current.copyWith(
          currentPhase: GamePhase.endPhase,
          isBattleOver: true,
          battleResult: battleResult,
          battleLog: [...current.battleLog, 'バトル終了！'],
        ),
      );
      return;
    }

    // Next turn
    state = AsyncValue.data(
      current.copyWith(
        currentTurn: current.currentTurn + 1,
        currentPhase: GamePhase.drawPhase,
      ),
    );

    await _executeDrawPhase();
  }
}
