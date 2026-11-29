import 'package:flutter/material.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/entity/ai_action_info.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';

class AiActionPresenter extends StatelessWidget {
  const AiActionPresenter({
    super.key,
    required this.action,
    required this.onComplete,
  });

  final AiActionInfo action;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withValues(alpha: 0.3),
        alignment: Alignment.center,
        child: _AiCardDisplay(
          key: ValueKey(action.card.id),
          action: action,
          onComplete: onComplete,
        ),
      ),
    );
  }
}

class _AiCardDisplay extends StatelessWidget {
  const _AiCardDisplay({
    super.key,
    required this.action,
    required this.onComplete,
  });

  final AiActionInfo action;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'AIの行動',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppColor.textMuted,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 200,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColor.surface,
                action.card.rarity.color.withValues(alpha: 0.3),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColor.negative.withValues(alpha: 0.5),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColor.negative.withValues(alpha: 0.2),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(action.card.icon, size: 32, color: action.card.rarity.color),
              const SizedBox(height: 6),
              Text(
                action.card.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColor.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColor.negative.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'AP${action.card.actionCost}',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColor.negative,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                alignment: WrapAlignment.center,
                children: action.effects
                    .map((e) => CardEffectRow(effect: e))
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    )
        .animate(onComplete: (_) => onComplete())
        .slideY(begin: -0.3, end: 0, duration: 300.ms, curve: Curves.easeOut)
        .fadeIn(duration: 300.ms)
        .then(delay: 800.ms)
        .fadeOut(duration: 300.ms);
  }
}
