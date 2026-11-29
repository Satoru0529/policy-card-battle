import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/features/home/state/home_state.dart';
import 'package:policy_card_battle/features/profile/provider/player_profile_controller.dart';

part 'home_controller.g.dart';

@riverpod
class HomeController extends _$HomeController {
  @override
  HomeState build() {
    final profile = ref.watch(playerProfileControllerProvider);

    return HomeState(
      profile: profile,
    );
  }
}
