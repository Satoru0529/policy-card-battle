import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/core/constant/game_phase.dart';
import 'package:policy_card_battle/features/battle/entity/ai_action_info.dart';
import 'package:policy_card_battle/features/battle/entity/battle_result_info.dart';
import 'package:policy_card_battle/features/battle/entity/player_state_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/event/entity/event_info.dart';

part 'battle_state.freezed.dart';

@freezed
abstract class BattleState with _$BattleState {
  const factory BattleState({
    @Default(1) int currentTurn,
    @Default(15) int maxTurns,
    @Default(PlayerStateInfo()) PlayerStateInfo playerState,
    @Default(PlayerStateInfo()) PlayerStateInfo aiState,
    @Default(GamePhase.drawPhase) GamePhase currentPhase,
    @Default(true) bool isPlayerTurn,
    @Default(AiDifficulty.normal) AiDifficulty difficulty,
    @Default(false) bool isBattleOver,
    BattleResultInfo? battleResult,
    EventInfo? currentEvent,
    @Default([]) List<String> battleLog,
    // AI action queue for step-by-step presentation
    @Default([]) List<AiActionInfo> pendingAiActions,
    AiActionInfo? currentAiAction,
    // Last played card for play animation
    CardInfo? lastPlayedCard,
  }) = _BattleState;

  const BattleState._();

  bool get isEventTurn =>
      currentTurn > 0 && currentTurn % 3 == 0 && currentTurn < maxTurns;
  String get turnDisplay => '$currentTurn / $maxTurns';
}
