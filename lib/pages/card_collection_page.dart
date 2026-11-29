import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/router/app_router.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/policy_card_widget.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';

@RoutePage()
class CardCollectionPage extends StatefulWidget {
  const CardCollectionPage({super.key});

  @override
  State<CardCollectionPage> createState() => _CardCollectionPageState();
}

class _CardCollectionPageState extends State<CardCollectionPage> {
  String? _selectedCategory;

  static const _categories = [
    CardMasterData.categoryEconomy,
    CardMasterData.categorySocial,
    CardMasterData.categorySecurity,
    CardMasterData.categoryEnvironment,
  ];

  List<dynamic> get _filteredCards {
    final allCards = CardMasterData.allCards;
    if (_selectedCategory == null) return allCards;
    return allCards.where((c) => c.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cards = _filteredCards;

    return Scaffold(
      appBar: AppBar(title: const Text('カード一覧')),
      body: Column(
        children: [
          // Category filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('すべて'),
                  selected: _selectedCategory == null,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = null),
                  selectedColor: AppColor.primary.withValues(alpha: 0.2),
                  checkmarkColor: AppColor.primary,
                ),
                const Gap(8),
                ..._categories.map((category) {
                  final isSelected = _selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                      selectedColor: AppColor.primary.withValues(alpha: 0.2),
                      checkmarkColor: AppColor.primary,
                    ),
                  );
                }),
              ],
            ),
          ),
          // Card grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];
                return PolicyCardWidget(
                  card: card,
                  onTap: () =>
                      context.router.push(CardDetailRoute(card: card)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
