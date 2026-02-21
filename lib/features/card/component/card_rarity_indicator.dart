import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/constant/card_rarity.dart';

class CardRarityIndicator extends StatelessWidget {
  const CardRarityIndicator({super.key, required this.rarity});

  final CardRarity rarity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: rarity.color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: rarity.color, width: 1),
      ),
      child: Text(
        rarity.label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: rarity.color,
        ),
      ),
    );
  }
}
