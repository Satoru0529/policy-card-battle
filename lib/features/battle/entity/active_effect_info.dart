import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';

part 'active_effect_info.freezed.dart';

@freezed
abstract class ActiveEffectInfo with _$ActiveEffectInfo {
  const factory ActiveEffectInfo({
    required String cardId,
    required List<CardEffectInfo> effects,
    required int remainingTurns,
  }) = _ActiveEffectInfo;
}
