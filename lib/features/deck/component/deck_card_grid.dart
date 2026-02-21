import 'package:flutter/material.dart';

import 'package:policy_card_battle/features/card/component/policy_card_widget.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class DeckCardGrid extends StatelessWidget {
  const DeckCardGrid({
    super.key,
    required this.cards,
    this.onCardTap,
    this.selectedCardIds = const [],
  });

  final List<CardInfo> cards;
  final void Function(CardInfo)? onCardTap;
  final List<String> selectedCardIds;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return PolicyCardWidget(
          card: card,
          isSelected: selectedCardIds.contains(card.id),
          onTap: () => onCardTap?.call(card),
        );
      },
    );
  }
}
