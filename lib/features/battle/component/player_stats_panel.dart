import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/entity/nation_stats_info.dart';

class PlayerStatsPanel extends StatelessWidget {
  const PlayerStatsPanel({
    super.key,
    required this.stats,
    required this.label,
    this.compact = false,
  });

  final NationStatsInfo stats;
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 8 : 12),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: compact ? 11 : 13,
              fontWeight: FontWeight.bold,
              color: AppColor.textPrimary,
            ),
          ),
          SizedBox(height: compact ? 4 : 8),
          ...StatType.values.map(
            (type) => _StatBar(
              type: type,
              value: stats.getStat(type),
              compact: compact,
            ),
          ),
          if (!compact) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '合計: ${stats.totalScore}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textSecondary,
                  ),
                ),
                if (stats.isBalanced)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColor.success.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'バランスボーナス +50',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppColor.success,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatBar extends StatelessWidget {
  const _StatBar({
    required this.type,
    required this.value,
    this.compact = false,
  });

  final StatType type;
  final int value;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: compact ? 2 : 4),
      child: Row(
        children: [
          Icon(type.icon, size: compact ? 12 : 14, color: type.color),
          SizedBox(width: compact ? 2 : 4),
          SizedBox(
            width: compact ? 40 : 56,
            child: Text(
              compact ? type.label.substring(0, 2) : type.label,
              style: TextStyle(
                fontSize: compact ? 9 : 11,
                color: AppColor.textSecondary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              height: compact ? 6 : 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: value / 100,
                  backgroundColor: AppColor.surfaceLight,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    value <= 20
                        ? AppColor.negative
                        : value <= 40
                            ? AppColor.warning
                            : type.color,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: compact ? 2 : 4),
          SizedBox(
            width: compact ? 20 : 28,
            child: Text(
              '$value',
              style: TextStyle(
                fontSize: compact ? 9 : 11,
                fontWeight: FontWeight.bold,
                color: value <= 20 ? AppColor.negative : AppColor.textPrimary,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
