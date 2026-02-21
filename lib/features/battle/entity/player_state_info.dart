import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/battle/entity/active_effect_info.dart';
import 'package:policy_card_battle/features/battle/entity/nation_stats_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

part 'player_state_info.freezed.dart';

@freezed
abstract class PlayerStateInfo with _$PlayerStateInfo {
  const factory PlayerStateInfo({
    @Default([]) List<CardInfo> hand,
    @Default([]) List<CardInfo> deck,
    @Default([]) List<CardInfo> discardPile,
    @Default([]) List<ActiveEffectInfo> activeEffects,
    @Default(3) int actionPoints,
    @Default(NationStatsInfo()) NationStatsInfo stats,
  }) = _PlayerStateInfo;

  const PlayerStateInfo._();

  int get maxHandSize => 5;
  bool get canDraw => hand.length < maxHandSize && (deck.isNotEmpty || discardPile.isNotEmpty);
}
