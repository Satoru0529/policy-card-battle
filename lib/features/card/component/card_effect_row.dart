import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';

class CardEffectRow extends StatelessWidget {
  const CardEffectRow({super.key, required this.effect});

  final CardEffectInfo effect;

  @override
  Widget build(BuildContext context) {
    final isPositive = effect.value > 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(effect.statType.icon, size: 14, color: effect.statType.color),
        const SizedBox(width: 4),
        Text(
          effect.statType.label,
          style: const TextStyle(fontSize: 11, color: AppColor.textSecondary),
        ),
        const SizedBox(width: 4),
        Text(
          '${isPositive ? '+' : ''}${effect.value}',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isPositive ? AppColor.positive : AppColor.negative,
          ),
        ),
      ],
    );
  }
}
