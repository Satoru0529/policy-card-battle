import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class ActionPointsWidget extends StatelessWidget {
  const ActionPointsWidget({
    super.key,
    required this.current,
    this.max = 3,
  });

  final int current;
  final int max;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'AP',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColor.accent,
          ),
        ),
        const SizedBox(width: 4),
        ...List.generate(max, (i) {
          final isFilled = i < current;
          return Padding(
            padding: const EdgeInsets.only(right: 2),
            child: Icon(
              isFilled ? Icons.circle : Icons.circle_outlined,
              size: 16,
              color: isFilled ? AppColor.accent : AppColor.textMuted,
            ),
          );
        }),
      ],
    );
  }
}
