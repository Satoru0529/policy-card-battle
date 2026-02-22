import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/core/component/async_value_widget.dart';
import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/core/router/app_router.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/provider/card_collection_controller.dart';
import 'package:policy_card_battle/features/deck/entity/deck_info.dart';
import 'package:policy_card_battle/features/deck/provider/deck_editor_controller.dart';

@RoutePage()
class BattleSetupPage extends ConsumerStatefulWidget {
  const BattleSetupPage({super.key});

  @override
  ConsumerState<BattleSetupPage> createState() => _BattleSetupPageState();
}

class _BattleSetupPageState extends ConsumerState<BattleSetupPage> {
  AiDifficulty _selectedDifficulty = AiDifficulty.normal;
  DeckInfo? _selectedDeck;

  @override
  Widget build(BuildContext context) {
    final deckStateAsync = ref.watch(deckEditorControllerProvider);
    final allCards = ref.watch(cardCollectionControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('バトル準備')),
      body: deckStateAsync.whenWidget(
        data: (deckState) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Deck selection
                const Text(
                  'デッキ選択',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                ),
                const Gap(12),
                if (deckState.decks.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColor.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColor.warning.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.warning, color: AppColor.warning, size: 32),
                        Gap(8),
                        Text(
                          'デッキがありません。\n先にデッキ編集画面でデッキを作成してください。',
                          style: TextStyle(
                            color: AppColor.textSecondary,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else
                  ...deckState.decks.map((deck) {
                    final isSelected = _selectedDeck?.id == deck.id;
                    final isValid = deck.cardIds.length == 20;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GestureDetector(
                        onTap: isValid
                            ? () => setState(() => _selectedDeck = deck)
                            : null,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColor.primary.withValues(alpha: 0.2)
                                : AppColor.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? AppColor.primary
                                  : isValid
                                      ? AppColor.surfaceLight
                                      : AppColor.textMuted.withValues(alpha: 0.3),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Opacity(
                            opacity: isValid ? 1.0 : 0.5,
                            child: Row(
                              children: [
                                Icon(
                                  isSelected
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color: isSelected
                                      ? AppColor.primary
                                      : AppColor.textMuted,
                                ),
                                const Gap(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        deck.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        '${deck.cardIds.length}/20枚${isValid ? '' : ' (未完成)'}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isValid
                                              ? AppColor.textSecondary
                                              : AppColor.warning,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),

                const Gap(24),

                // Difficulty selection
                const Text(
                  '難易度',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                ),
                const Gap(12),
                ...AiDifficulty.values.map((diff) {
                  final isSelected = _selectedDifficulty == diff;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedDifficulty = diff),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.primary.withValues(alpha: 0.2)
                              : AppColor.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColor.primary
                                : AppColor.surfaceLight,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: isSelected
                                  ? AppColor.primary
                                  : AppColor.textMuted,
                            ),
                            const Gap(12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    diff.label,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    diff.description,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColor.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                const Gap(32),

                // Start battle button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selectedDeck != null
                        ? () {
                            final deckCards = _selectedDeck!.cardIds
                                .map((id) {
                                  return allCards.firstWhere(
                                    (c) => c.id == id,
                                  );
                                })
                                .toList();
                            context.router.push(
                              BattleRoute(
                                deckCards: deckCards,
                                difficulty: _selectedDifficulty,
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      disabledBackgroundColor:
                          AppColor.textMuted.withValues(alpha: 0.2),
                    ),
                    child: const Text(
                      'バトル開始',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
