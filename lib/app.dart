import 'package:flutter/material.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/core/component/loading_overlay.dart';
import 'package:policy_card_battle/core/router/app_router.dart';
import 'package:policy_card_battle/core/theme/app_theme.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: '政策カードバトル',
      theme: AppTheme.darkTheme,
      routerDelegate: router.delegate(),
      routeInformationParser: router.defaultRouteParser(),
      builder: (context, child) {
        return LoadingOverlay(child: child ?? const SizedBox.shrink());
      },
    );
  }
}
