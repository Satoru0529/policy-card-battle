import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/features/deck/repository/deck_repository.dart';
import 'package:policy_card_battle/features/home/state/home_state.dart';
import 'package:policy_card_battle/features/profile/provider/player_profile_controller.dart';

part 'home_controller.g.dart';

@riverpod
class HomeController extends _$HomeController {
  @override
  HomeState build() {
    final profile = ref.watch(playerProfileControllerProvider);
    final deckResult = ref.read(deckRepositoryProvider).getAllDecks();
    final deckCount = deckResult.valueOrNull?.length ?? 0;

    return HomeState(
      profile: profile,
      deckCount: deckCount,
    );
  }
}
