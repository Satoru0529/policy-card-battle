import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/core/component/async_value_widget.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/card/provider/card_collection_controller.dart';
import 'package:policy_card_battle/features/deck/component/card_picker_sheet.dart';
import 'package:policy_card_battle/features/deck/component/deck_slot_widget.dart';
import 'package:policy_card_battle/features/deck/entity/deck_info.dart';
import 'package:policy_card_battle/features/deck/provider/deck_editor_controller.dart';

@RoutePage()
class DeckEditorPage extends ConsumerWidget {
  const DeckEditorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(deckEditorControllerProvider);
    final controller = ref.watch(deckEditorControllerProvider.notifier);
    final allCards = ref.watch(cardCollectionControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('デッキ編集'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showCreateDeckDialog(context, controller),
          ),
        ],
      ),
      body: stateAsync.whenWidget(
        data: (state) {
          if (!state.hasDeck) {
            return _buildDeckList(context, state.decks, controller);
          }
          return _buildDeckEditor(
            context,
            state.currentDeck!,
            allCards,
            controller,
            ref,
          );
        },
      ),
    );
  }

  Widget _buildDeckList(
    BuildContext context,
    List<DeckInfo> decks,
    DeckEditorController controller,
  ) {
    if (decks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.style, size: 64, color: AppColor.textMuted),
            const Gap(16),
            const Text(
              'デッキがありません',
              style: TextStyle(color: AppColor.textSecondary, fontSize: 16),
            ),
            const Gap(16),
            ElevatedButton.icon(
              onPressed: () =>
                  _showCreateDeckDialog(context, controller),
              icon: const Icon(Icons.add),
              label: const Text('新しいデッキを作成'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: decks.length,
      itemBuilder: (context, index) {
        final deck = decks[index];
        return Card(
          color: AppColor.surface,
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text(
              deck.name,
              style: const TextStyle(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              '${deck.cardIds.length}/20枚',
              style: const TextStyle(color: AppColor.textSecondary),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.delete, color: AppColor.negative),
                  onPressed: () => controller.deleteDeck(deck.id),
                ),
                const Icon(Icons.chevron_right, color: AppColor.textMuted),
              ],
            ),
            onTap: () => controller.selectDeck(deck),
          ),
        );
      },
    );
  }

  Widget _buildDeckEditor(
    BuildContext context,
    DeckInfo deck,
    List<CardInfo> allCards,
    DeckEditorController controller,
    WidgetRef ref,
  ) {
    final cardMap = {for (final c in allCards) c.id: c};

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  ref.invalidate(deckEditorControllerProvider);
                },
              ),
              Expanded(
                child: Text(
                  '${deck.name} (${deck.cardIds.length}/20)',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                ),
              ),
              if (deck.cardIds.length < 20)
                ElevatedButton.icon(
                  onPressed: () {
                    CardPickerSheet.show(
                      context,
                      availableCards: allCards,
                      onCardSelected: (card) {
                        controller.addCardToDeck(card.id);
                      },
                    );
                  },
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('追加'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              childAspectRatio: 0.7,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: 20,
            itemBuilder: (context, index) {
              final cardId =
                  index < deck.cardIds.length ? deck.cardIds[index] : null;
              final card = cardId != null ? cardMap[cardId] : null;
              return DeckSlotWidget(
                index: index,
                card: card,
                onRemove: card != null
                    ? () => controller.removeCardFromDeck(index)
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }

  void _showCreateDeckDialog(
    BuildContext context,
    DeckEditorController controller,
  ) {
    final textController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColor.surface,
        title: const Text(
          '新しいデッキ',
          style: TextStyle(color: AppColor.textPrimary),
        ),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'デッキ名を入力',
            hintStyle: TextStyle(color: AppColor.textMuted),
          ),
          style: const TextStyle(color: AppColor.textPrimary),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('キャンセル'),
          ),
          ElevatedButton(
            onPressed: () {
              if (textController.text.isNotEmpty) {
                controller.createNewDeck(textController.text);
                Navigator.pop(context);
              }
            },
            child: const Text('作成'),
          ),
        ],
      ),
    );
  }
}
