import 'package:flutter/material.dart';

import 'package:policy_card_battle/features/card/component/policy_card_widget.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class HandAreaWidget extends StatelessWidget {
  const HandAreaWidget({
    super.key,
    required this.hand,
    required this.actionPoints,
    this.onCardTap,
    this.selectedCardId,
    this.enabled = true,
  });

  final List<CardInfo> hand;
  final int actionPoints;
  final void Function(CardInfo)? onCardTap;
  final String? selectedCardId;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: hand.length,
        itemBuilder: (context, index) {
          final card = hand[index];
          final isPlayable = enabled && card.actionCost <= actionPoints;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: PolicyCardWidget(
              card: card,
              isSelected: card.id == selectedCardId,
              isPlayable: isPlayable,
              onTap: isPlayable ? () => onCardTap?.call(card) : null,
            ),
          );
        },
      ),
    );
  }
}
