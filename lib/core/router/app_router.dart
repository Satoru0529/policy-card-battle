import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/features/battle/entity/battle_result_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/pages/home_page.dart';
import 'package:policy_card_battle/pages/battle_setup_page.dart';
import 'package:policy_card_battle/pages/battle_page.dart';
import 'package:policy_card_battle/pages/deck_editor_page.dart';
import 'package:policy_card_battle/pages/card_detail_page.dart';
import 'package:policy_card_battle/pages/result_page.dart';

part 'app_router.gr.dart';
part 'app_router.g.dart';

@riverpod
AppRouter appRouter(Ref ref) {
  return AppRouter(ref);
}

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter(this.ref);
  final Ref ref;

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: HomeRoute.page,
          path: '/',
          initial: true,
        ),
        AutoRoute(
          page: BattleSetupRoute.page,
          path: '/battle-setup',
        ),
        AutoRoute(
          page: BattleRoute.page,
          path: '/battle',
        ),
        AutoRoute(
          page: DeckEditorRoute.page,
          path: '/deck-editor',
        ),
        AutoRoute(
          page: CardDetailRoute.page,
          path: '/card-detail',
        ),
        AutoRoute(
          page: ResultRoute.page,
          path: '/result',
        ),
      ];
}
