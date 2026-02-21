import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/deck/entity/deck_info.dart';

part 'deck_editor_state.freezed.dart';

@freezed
abstract class DeckEditorState with _$DeckEditorState {
  const factory DeckEditorState({
    @Default([]) List<DeckInfo> decks,
    DeckInfo? currentDeck,
    @Default([]) List<CardInfo> availableCards,
    @Default('') String categoryFilter,
  }) = _DeckEditorState;

  const DeckEditorState._();

  bool get hasDeck => currentDeck != null;
  int get currentDeckSize => currentDeck?.cardIds.length ?? 0;
  bool get isDeckFull => currentDeckSize >= 20;
}
