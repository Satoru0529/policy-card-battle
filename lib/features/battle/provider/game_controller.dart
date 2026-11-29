import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/core/constant/game_phase.dart';
import 'package:policy_card_battle/core/mixin/loading_mixin.dart';
import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/features/battle/entity/ai_action_info.dart';
import 'package:policy_card_battle/features/battle/repository/ai_strategy_repository.dart';
import 'package:policy_card_battle/features/battle/repository/battle_logic_repository.dart';
import 'package:policy_card_battle/features/battle/state/battle_state.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';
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
    required AiDifficulty difficulty,
  }) async {
    Logger.info('Starting battle with difficulty: ${difficulty.label}');

    final allCards = CardMasterData.allCards;
    final playerDeckCards = List<CardInfo>.from(allCards)..shuffle(Random());
    final playerState = _battleLogic.initializeBattle(playerDeckCards);
    final aiDeckCards = List<CardInfo>.from(allCards)..shuffle(Random());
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
        lastPlayedCard: null,
        battleLog: [
          ...current.battleLog,
          'ターン${current.currentTurn}: カードをドローしました',
        ],
      ),
    );
  }

  Future<void> playCard(CardInfo card) async {
    final current = await future;
    if (current.currentPhase != GamePhase.actionPhase ||
        !current.isPlayerTurn) {
      return;
    }
    if (card.actionCost > current.playerState.actionPoints) return;

    final result = _battleLogic.applyCardEffects(current.playerState, card);

    state = AsyncValue.data(
      current.copyWith(
        playerState: result.playerState,
        lastPlayedCard: card,
        battleLog: [
          ...current.battleLog,
          '${card.name}をプレイ！',
        ],
      ),
    );
  }

  /// Clear lastPlayedCard after banner animation completes
  Future<void> clearLastPlayedCard() async {
    final current = await future;
    state = AsyncValue.data(
      current.copyWith(lastPlayedCard: null),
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
        lastPlayedCard: null,
        battleLog: [...current.battleLog, 'プレイヤーのターン終了'],
      ),
    );

    // AI turn
    await _executeAiTurn();
  }

  Future<void> _executeAiTurn() async {
    final current = await future;
    Logger.info('AI Turn');

    final aiState = current.aiState;
    final cardsToPlay = _aiStrategy.selectCardsToPlay(
      aiState,
      current.difficulty,
    );

    // Filter to only playable cards
    final playableCards = <CardInfo>[];
    var remainingAp = aiState.actionPoints;
    for (final card in cardsToPlay) {
      if (card.actionCost <= remainingAp) {
        playableCards.add(card);
        remainingAp -= card.actionCost;
      }
    }

    if (playableCards.isEmpty) {
      // No cards to play — process active effects and move on
      final processedAi = _battleLogic.processActiveEffects(aiState);
      state = AsyncValue.data(
        current.copyWith(
          aiState: processedAi,
          battleLog: [
            ...current.battleLog,
            'AIはパスしました',
            'AIのターン終了',
          ],
        ),
      );
      if (current.isEventTurn) {
        await _executeEventPhase();
      } else {
        await _executeEndPhase();
      }
      return;
    }

    // Queue AI actions for step-by-step presentation
    final actions = playableCards
        .map((card) =>
            AiActionInfo(card: card, effects: card.effects))
        .toList();

    state = AsyncValue.data(
      current.copyWith(
        currentAiAction: actions.first,
        pendingAiActions: actions.length > 1 ? actions.sublist(1) : [],
        isPlayerTurn: false,
        battleLog: [...current.battleLog, 'AIのターン開始'],
      ),
    );
  }

  /// Called by UI after AI action animation completes
  Future<void> advanceAiAction() async {
    final current = await future;
    if (current.currentAiAction == null) return;

    // Apply the current AI action
    final card = current.currentAiAction!.card;
    var aiState = current.aiState;
    final result = _battleLogic.applyCardEffects(aiState, card);
    aiState = result.playerState;

    final logs = [...current.battleLog, 'AIが${card.name}をプレイ'];

    if (current.pendingAiActions.isEmpty) {
      // All AI cards processed
      aiState = _battleLogic.processActiveEffects(aiState);
      state = AsyncValue.data(
        current.copyWith(
          aiState: aiState,
          currentAiAction: null,
          pendingAiActions: [],
          battleLog: [...logs, 'AIのターン終了'],
        ),
      );
      // Proceed to event/end phase
      if (current.isEventTurn) {
        await _executeEventPhase();
      } else {
        await _executeEndPhase();
      }
    } else {
      // Queue next action
      state = AsyncValue.data(
        current.copyWith(
          aiState: aiState,
          currentAiAction: current.pendingAiActions.first,
          pendingAiActions: current.pendingAiActions.sublist(1),
          battleLog: logs,
        ),
      );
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
