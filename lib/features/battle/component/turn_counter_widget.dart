import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class TurnCounterWidget extends StatelessWidget {
  const TurnCounterWidget({
    super.key,
    required this.currentTurn,
    required this.maxTurns,
  });

  final int currentTurn;
  final int maxTurns;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.flag, size: 14, color: AppColor.textSecondary),
          const SizedBox(width: 4),
          Text(
            'ターン $currentTurn / $maxTurns',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColor.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
