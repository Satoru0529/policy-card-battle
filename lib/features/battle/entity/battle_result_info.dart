import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/battle/entity/nation_stats_info.dart';

part 'battle_result_info.freezed.dart';

enum BattleOutcome { win, lose, draw }

@freezed
abstract class BattleResultInfo with _$BattleResultInfo {
  const factory BattleResultInfo({
    required BattleOutcome outcome,
    required NationStatsInfo playerStats,
    required NationStatsInfo aiStats,
    required int playerScore,
    required int aiScore,
    required int turnsPlayed,
    required int expGained,
  }) = _BattleResultInfo;
}
