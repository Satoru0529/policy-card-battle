import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';
import 'package:policy_card_battle/features/card/component/card_rarity_indicator.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

@RoutePage()
class CardDetailPage extends StatelessWidget {
  const CardDetailPage({super.key, required this.card});

  final CardInfo card;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(card.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 200,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColor.surface,
                      card.rarity.color.withValues(alpha: 0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: card.rarity.color, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: card.rarity.color.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(card.icon, size: 48, color: card.rarity.color),
                    const Gap(8),
                    Text(
                      card.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Gap(8),
                    CardRarityIndicator(rarity: card.rarity),
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.accent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'AP ${card.actionCost}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColor.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Gap(24),
            Text(
              card.category,
              style: const TextStyle(
                fontSize: 12,
                color: AppColor.textMuted,
              ),
            ),
            const Gap(8),
            Text(
              card.description,
              style: const TextStyle(
                fontSize: 16,
                color: AppColor.textSecondary,
                height: 1.6,
              ),
            ),
            const Gap(24),
            const Text(
              '効果',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.textPrimary,
              ),
            ),
            const Gap(12),
            ...card.effects.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: CardEffectRow(effect: e),
              ),
            ),
            if (card.flavorText.isNotEmpty) ...[
              const Gap(24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColor.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColor.textMuted.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  card.flavorText,
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: AppColor.textMuted.withValues(alpha: 0.8),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
