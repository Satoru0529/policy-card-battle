import 'package:flutter/material.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'package:policy_card_battle/core/constant/card_rarity.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class CardPlayedBanner extends StatelessWidget {
  const CardPlayedBanner({
    super.key,
    required this.card,
    required this.onComplete,
  });

  final CardInfo card;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: onComplete,
        behavior: HitTestBehavior.opaque,
        child: Container(
          color: Colors.black.withValues(alpha: 0.3),
          alignment: Alignment.center,
          child: _BannerContent(card: card, onComplete: onComplete),
        ),
      ),
    );
  }
}

class _BannerContent extends StatelessWidget {
  const _BannerContent({
    required this.card,
    required this.onComplete,
  });

  final CardInfo card;
  final VoidCallback onComplete;

  double get _scale => switch (card.rarity) {
        CardRarity.common => 0.85,
        CardRarity.rare => 0.95,
        CardRarity.epic => 1.0,
        CardRarity.legendary => 1.1,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240 * _scale,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.surface,
            card.rarity.color.withValues(alpha: 0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: card.rarity.color, width: 2),
        boxShadow: [
          BoxShadow(
            color: card.rarity.color.withValues(alpha: 0.4),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(card.icon, size: 40 * _scale, color: card.rarity.color),
          const SizedBox(height: 6),
          Text(
            card.name,
            style: TextStyle(
              fontSize: 18 * _scale,
              fontWeight: FontWeight.bold,
              color: AppColor.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            card.rarity.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: card.rarity.color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            card.description,
            style: const TextStyle(
              fontSize: 11,
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            alignment: WrapAlignment.center,
            children:
                card.effects.map((e) => CardEffectRow(effect: e)).toList(),
          ),
        ],
      ),
    )
        .animate(onComplete: (_) => onComplete())
        .fadeIn(duration: 200.ms)
        .scale(
          begin: const Offset(0.8, 0.8),
          end: const Offset(1.0, 1.0),
          duration: 200.ms,
          curve: Curves.easeOut,
        )
        .then(delay: 800.ms)
        .fadeOut(duration: 400.ms)
        .slideY(begin: 0, end: -0.1, duration: 400.ms);
  }
}
