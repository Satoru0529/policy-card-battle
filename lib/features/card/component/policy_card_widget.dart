import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';
import 'package:policy_card_battle/features/card/component/card_rarity_indicator.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class PolicyCardWidget extends StatelessWidget {
  const PolicyCardWidget({
    super.key,
    required this.card,
    this.onTap,
    this.isSelected = false,
    this.isPlayable = true,
    this.compact = false,
  });

  final CardInfo card;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool isPlayable;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isPlayable ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: compact ? 100 : 160,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColor.surface,
              isSelected
                  ? card.rarity.color.withValues(alpha: 0.3)
                  : AppColor.surfaceLight,
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? card.rarity.color
                : isPlayable
                    ? card.rarity.color.withValues(alpha: 0.3)
                    : AppColor.textMuted.withValues(alpha: 0.2),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: card.rarity.color.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Opacity(
          opacity: isPlayable ? 1.0 : 0.5,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(card.icon, size: compact ? 14 : 18, color: card.rarity.color),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        card.name,
                        style: TextStyle(
                          fontSize: compact ? 11 : 13,
                          fontWeight: FontWeight.bold,
                          color: AppColor.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.accent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'AP${card.actionCost}',
                        style: TextStyle(
                          fontSize: compact ? 9 : 10,
                          fontWeight: FontWeight.bold,
                          color: AppColor.accent,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(4),
                CardRarityIndicator(rarity: card.rarity),
                if (!compact) ...[
                  const Gap(6),
                  Text(
                    card.description,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColor.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(6),
                  Wrap(
                    spacing: 4,
                    runSpacing: 2,
                    children: card.effects
                        .map((e) => CardEffectRow(effect: e))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
