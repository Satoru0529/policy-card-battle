import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';

part 'event_choice_info.freezed.dart';

@freezed
abstract class EventChoiceInfo with _$EventChoiceInfo {
  const factory EventChoiceInfo({
    required String label,
    required String description,
    required List<CardEffectInfo> effects,
  }) = _EventChoiceInfo;
}
