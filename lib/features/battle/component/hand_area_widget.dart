import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class HandAreaWidget extends StatelessWidget {
  const HandAreaWidget({
    super.key,
    required this.hand,
    required this.actionPoints,
    this.onCardTap,
    this.enabled = true,
  });

  final List<CardInfo> hand;
  final int actionPoints;
  final void Function(CardInfo)? onCardTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          for (int i = 0; i < hand.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: _HandCard(
                  card: hand[i],
                  isPlayable: enabled && hand[i].actionCost <= actionPoints,
                  onTap: () => _showCardDetail(context, hand[i]),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showCardDetail(BuildContext context, CardInfo card) {
    final isPlayable = enabled && card.actionCost <= actionPoints;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => _CardDetailSheet(
        card: card,
        isPlayable: isPlayable,
        onPlay: () {
          Navigator.of(sheetContext).pop();
          HapticFeedback.mediumImpact();
          onCardTap?.call(card);
        },
      ),
    );
  }
}

class _HandCard extends StatelessWidget {
  const _HandCard({
    required this.card,
    required this.isPlayable,
    required this.onTap,
  });

  final CardInfo card;
  final bool isPlayable;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColor.surface,
              card.rarity.color.withValues(alpha: 0.15),
            ],
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isPlayable
                ? card.rarity.color.withValues(alpha: 0.6)
                : AppColor.textMuted.withValues(alpha: 0.2),
            width: 1.5,
          ),
        ),
        child: Opacity(
          opacity: isPlayable ? 1.0 : 0.5,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card icon
              Icon(
                card.icon,
                size: 24,
                color: card.rarity.color,
              ),
              const SizedBox(height: 2),
              // Card name
              Text(
                card.name,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColor.textPrimary,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              // AP cost + rarity dot
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'AP${card.actionCost}',
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: AppColor.accent,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: card.rarity.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardDetailSheet extends StatelessWidget {
  const _CardDetailSheet({
    required this.card,
    required this.isPlayable,
    required this.onPlay,
  });

  final CardInfo card;
  final bool isPlayable;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColor.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Card name + rarity + AP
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
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      card.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: card.rarity.color.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: card.rarity.color),
                      ),
                      child: Text(
                        card.rarity.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: card.rarity.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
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
          const SizedBox(height: 12),
          // Description
          Text(
            card.description,
            style: const TextStyle(
              fontSize: 14,
              color: AppColor.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          // Effects
          const Text(
            '効果',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColor.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children:
                card.effects.map((e) => CardEffectRow(effect: e)).toList(),
          ),
          const SizedBox(height: 20),
          // Play button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isPlayable ? onPlay : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primary,
                disabledBackgroundColor: AppColor.surfaceLight,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                isPlayable ? 'このカードをプレイ' : 'APが足りません',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color:
                      isPlayable ? AppColor.textPrimary : AppColor.textMuted,
                ),
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 200.ms)
        .slideY(begin: 0.05, end: 0, duration: 200.ms);
  }
}
