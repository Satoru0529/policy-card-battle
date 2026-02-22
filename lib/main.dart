import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/app.dart';
import 'package:policy_card_battle/core/repository/local_storage/hive_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveBoxes.initialize();

  final deckBox = await HiveBoxes.openDeckBox();
  final profileBox = await HiveBoxes.openProfileBox();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    ProviderScope(
      overrides: [
        deckBoxProvider.overrideWithValue(deckBox),
        profileBoxProvider.overrideWithValue(profileBox),
      ],
      child: const App(),
    ),
  );
}
