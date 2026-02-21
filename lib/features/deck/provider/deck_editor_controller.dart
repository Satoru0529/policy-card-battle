import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/mixin/loading_mixin.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';
import 'package:policy_card_battle/features/deck/entity/deck_info.dart';
import 'package:policy_card_battle/features/deck/repository/deck_repository.dart';
import 'package:policy_card_battle/features/deck/state/deck_editor_state.dart';

part 'deck_editor_controller.g.dart';

@riverpod
class DeckEditorController extends _$DeckEditorController
    with LoadingMixin<DeckEditorState> {
  DeckRepository get _deckRepository => ref.read(deckRepositoryProvider);

  @override
  Future<DeckEditorState> build() async {
    final decksResult = _deckRepository.getAllDecks();
    final decks = decksResult.unwrapOr([]);
    final allCards = CardMasterData.allCards;

    return DeckEditorState(
      decks: decks,
      availableCards: allCards,
    );
  }

  Future<void> createNewDeck(String name) async {
    final currentState = await future;
    final newDeck = DeckInfo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      cardIds: [],
      createdAt: DateTime.now(),
    );
    _deckRepository.saveDeck(newDeck);
    state = AsyncValue.data(
      currentState.copyWith(
        decks: [...currentState.decks, newDeck],
        currentDeck: newDeck,
      ),
    );
  }

  Future<void> selectDeck(DeckInfo deck) async {
    final currentState = await future;
    state = AsyncValue.data(currentState.copyWith(currentDeck: deck));
  }

  Future<void> addCardToDeck(String cardId) async {
    final currentState = await future;
    final deck = currentState.currentDeck;
    if (deck == null || deck.cardIds.length >= 20) return;

    final updatedDeck = deck.copyWith(
      cardIds: [...deck.cardIds, cardId],
    );
    _deckRepository.saveDeck(updatedDeck);

    final updatedDecks = currentState.decks
        .map((d) => d.id == updatedDeck.id ? updatedDeck : d)
        .toList();
    state = AsyncValue.data(
      currentState.copyWith(
        currentDeck: updatedDeck,
        decks: updatedDecks,
      ),
    );
  }

  Future<void> removeCardFromDeck(int index) async {
    final currentState = await future;
    final deck = currentState.currentDeck;
    if (deck == null || index < 0 || index >= deck.cardIds.length) return;

    final newCardIds = List<String>.from(deck.cardIds)..removeAt(index);
    final updatedDeck = deck.copyWith(cardIds: newCardIds);
    _deckRepository.saveDeck(updatedDeck);

    final updatedDecks = currentState.decks
        .map((d) => d.id == updatedDeck.id ? updatedDeck : d)
        .toList();
    state = AsyncValue.data(
      currentState.copyWith(
        currentDeck: updatedDeck,
        decks: updatedDecks,
      ),
    );
  }

  Future<void> deleteDeck(String deckId) async {
    final currentState = await future;
    _deckRepository.deleteDeck(deckId);
    final updatedDecks =
        currentState.decks.where((d) => d.id != deckId).toList();
    state = AsyncValue.data(
      currentState.copyWith(
        decks: updatedDecks,
        currentDeck:
            currentState.currentDeck?.id == deckId
                ? null
                : currentState.currentDeck,
      ),
    );
  }

  Future<void> setCategoryFilter(String category) async {
    final currentState = await future;
    final allCards = CardMasterData.allCards;
    final filtered = category.isEmpty
        ? allCards
        : allCards.where((c) => c.category == category).toList();
    state = AsyncValue.data(
      currentState.copyWith(
        categoryFilter: category,
        availableCards: filtered,
      ),
    );
  }
}
