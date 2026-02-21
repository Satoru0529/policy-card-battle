import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/policy_card_widget.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';

class CardPickerSheet extends StatefulWidget {
  const CardPickerSheet({
    super.key,
    required this.availableCards,
    required this.onCardSelected,
  });

  final List<CardInfo> availableCards;
  final void Function(CardInfo) onCardSelected;

  static void show(
    BuildContext context, {
    required List<CardInfo> availableCards,
    required void Function(CardInfo) onCardSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.background,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CardPickerSheet(
        availableCards: availableCards,
        onCardSelected: onCardSelected,
      ),
    );
  }

  @override
  State<CardPickerSheet> createState() => _CardPickerSheetState();
}

class _CardPickerSheetState extends State<CardPickerSheet> {
  String _selectedCategory = '';

  List<String> get _categories => [
        '',
        CardMasterData.categoryEconomy,
        CardMasterData.categorySocial,
        CardMasterData.categorySecurity,
        CardMasterData.categoryEnvironment,
      ];

  List<CardInfo> get _filteredCards {
    if (_selectedCategory.isEmpty) return widget.availableCards;
    return widget.availableCards
        .where((c) => c.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColor.textMuted,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const Gap(12),
                  const Text(
                    'カードを選択',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.textPrimary,
                    ),
                  ),
                  const Gap(12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat.isEmpty ? '全て' : cat),
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => _selectedCategory = cat);
                            },
                            selectedColor: AppColor.primary,
                            backgroundColor: AppColor.surface,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? AppColor.textPrimary
                                  : AppColor.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                controller: scrollController,
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: _filteredCards.length,
                itemBuilder: (context, index) {
                  final card = _filteredCards[index];
                  return PolicyCardWidget(
                    card: card,
                    onTap: () {
                      widget.onCardSelected(card);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
