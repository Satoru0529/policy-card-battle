import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';

part 'card_collection_controller.g.dart';

@Riverpod(keepAlive: true)
class CardCollectionController extends _$CardCollectionController {
  @override
  List<CardInfo> build() {
    return CardMasterData.allCards;
  }

  List<CardInfo> getCardsByCategory(String category) {
    return state.where((c) => c.category == category).toList();
  }

  CardInfo? getCardById(String id) {
    try {
      return state.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  List<CardInfo> getAvailableCards(List<String> unlockedCardIds) {
    if (unlockedCardIds.isEmpty) return state;
    return state.where((c) => unlockedCardIds.contains(c.id)).toList();
  }
}
