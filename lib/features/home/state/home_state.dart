import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/profile/entity/player_profile_info.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(PlayerProfileInfo()) PlayerProfileInfo profile,
    @Default(0) int deckCount,
  }) = _HomeState;
}
