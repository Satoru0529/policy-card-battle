import 'package:hive_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'hive_provider.g.dart';

@Riverpod(keepAlive: true)
Box<String> deckBox(Ref ref) {
  throw UnimplementedError('Must be overridden in ProviderScope');
}

@Riverpod(keepAlive: true)
Box<String> profileBox(Ref ref) {
  throw UnimplementedError('Must be overridden in ProviderScope');
}

class HiveBoxes {
  static const String deckBoxName = 'decks';
  static const String profileBoxName = 'profile';

  static Future<void> initialize() async {
    await Hive.initFlutter();
  }

  static Future<Box<String>> openDeckBox() async {
    return Hive.openBox<String>(deckBoxName);
  }

  static Future<Box<String>> openProfileBox() async {
    return Hive.openBox<String>(profileBoxName);
  }
}
