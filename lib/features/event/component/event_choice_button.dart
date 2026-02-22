import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/component/card_effect_row.dart';
import 'package:policy_card_battle/features/event/entity/event_choice_info.dart';

class EventChoiceButton extends StatelessWidget {
  const EventChoiceButton({
    super.key,
    required this.choice,
    required this.onTap,
  });

  final EventChoiceInfo choice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColor.surfaceLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColor.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              choice.label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColor.textPrimary,
              ),
            ),
            const Gap(4),
            Text(
              choice.description,
              style: const TextStyle(
                fontSize: 12,
                color: AppColor.textSecondary,
              ),
            ),
            const Gap(8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: choice.effects
                  .map((e) => CardEffectRow(effect: e))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
