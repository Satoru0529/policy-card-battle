import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class ScoreComparisonBar extends StatelessWidget {
  const ScoreComparisonBar({
    super.key,
    required this.playerScore,
    required this.aiScore,
  });

  final int playerScore;
  final int aiScore;

  @override
  Widget build(BuildContext context) {
    final total = playerScore + aiScore;
    final playerRatio = total > 0 ? playerScore / total : 0.5;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'あなた: $playerScore',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: AppColor.primary,
              ),
            ),
            Text(
              'AI: $aiScore',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: AppColor.negative,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 8,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              child: Row(
                children: [
                  Flexible(
                    flex: (playerRatio * 1000).round().clamp(1, 999),
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColor.primary, AppColor.primaryVariant],
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    flex: ((1 - playerRatio) * 1000).round().clamp(1, 999),
                    child: Container(color: AppColor.negative),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
