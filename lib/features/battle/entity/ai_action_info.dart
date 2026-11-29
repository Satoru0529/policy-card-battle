import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

part 'ai_action_info.freezed.dart';

@freezed
abstract class AiActionInfo with _$AiActionInfo {
  const factory AiActionInfo({
    required CardInfo card,
    required List<CardEffectInfo> effects,
  }) = _AiActionInfo;
}
