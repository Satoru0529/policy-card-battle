import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/core/constant/stat_type.dart';

part 'card_effect_info.freezed.dart';

@freezed
abstract class CardEffectInfo with _$CardEffectInfo {
  const factory CardEffectInfo({
    required StatType statType,
    required int value,
  }) = _CardEffectInfo;
}
