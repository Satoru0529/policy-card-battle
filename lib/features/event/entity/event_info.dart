import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/event/entity/event_choice_info.dart';

part 'event_info.freezed.dart';

@freezed
abstract class EventInfo with _$EventInfo {
  const factory EventInfo({
    required String id,
    required String name,
    required String description,
    required EventChoiceInfo choiceA,
    required EventChoiceInfo choiceB,
  }) = _EventInfo;
}
