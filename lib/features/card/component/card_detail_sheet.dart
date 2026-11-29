import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';
import 'package:policy_card_battle/features/card/component/card_rarity_indicator.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class CardDetailSheet extends StatelessWidget {
  const CardDetailSheet({super.key, required this.card});

  final CardInfo card;

  static void show(BuildContext context, CardInfo card) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CardDetailSheet(card: card),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColor.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const Gap(16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: card.rarity.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(card.icon, size: 32, color: card.rarity.color),
              ),
              const Gap(12),
              Expanded(
                child: Text(
                  card.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.accent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'AP ${card.actionCost}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColor.accent,
                  ),
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              CardRarityIndicator(rarity: card.rarity),
              const Gap(8),
              Text(
                card.category,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColor.textMuted,
                ),
              ),
            ],
          ),
          const Gap(16),
          Text(
            card.description,
            style: const TextStyle(
              fontSize: 14,
              color: AppColor.textSecondary,
              height: 1.5,
            ),
          ),
          const Gap(16),
          const Text(
            '効果',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColor.textPrimary,
            ),
          ),
          const Gap(8),
          ...card.effects.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: CardEffectRow(effect: e),
            ),
          ),
          if (card.flavorText.isNotEmpty) ...[
            const Gap(16),
            Text(
              card.flavorText,
              style: TextStyle(
                fontSize: 12,
                fontStyle: FontStyle.italic,
                color: AppColor.textMuted.withValues(alpha: 0.8),
              ),
            ),
          ],
          const Gap(16),
        ],
      ),
    );
  }
}
