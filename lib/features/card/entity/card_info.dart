import 'package:flutter/widgets.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/core/constant/card_rarity.dart';
import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';

part 'card_info.freezed.dart';

@freezed
abstract class CardInfo with _$CardInfo {
  const factory CardInfo({
    required String id,
    required String name,
    required String description,
    required CardRarity rarity,
    required List<CardEffectInfo> effects,
    required int actionCost,
    @Default(0) int duration,
    @Default('') String flavorText,
    required String category,
    required IconData icon,
  }) = _CardInfo;
}
