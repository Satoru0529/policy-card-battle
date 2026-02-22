import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/entity/nation_stats_info.dart';

class FinalStatsComparison extends StatelessWidget {
  const FinalStatsComparison({
    super.key,
    required this.playerStats,
    required this.aiStats,
  });

  final NationStatsInfo playerStats;
  final NationStatsInfo aiStats;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: StatType.values.map((type) {
        final playerVal = playerStats.getStat(type);
        final aiVal = aiStats.getStat(type);
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              SizedBox(
                width: 40,
                child: Text(
                  '$playerVal',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: playerVal > aiVal
                        ? AppColor.positive
                        : playerVal < aiVal
                            ? AppColor.negative
                            : AppColor.textPrimary,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(type.icon, size: 14, color: type.color),
                    const SizedBox(width: 4),
                    Text(
                      type.label,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 40,
                child: Text(
                  '$aiVal',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: aiVal > playerVal
                        ? AppColor.positive
                        : aiVal < playerVal
                            ? AppColor.negative
                            : AppColor.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
