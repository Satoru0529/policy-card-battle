import 'package:flutter/material.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/entity/nation_stats_info.dart';

class PlayerStatsPanel extends StatefulWidget {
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
  State<PlayerStatsPanel> createState() => _PlayerStatsPanelState();
}

class _PlayerStatsPanelState extends State<PlayerStatsPanel> {
  Map<StatType, int> _statDeltas = {};

  @override
  void didUpdateWidget(PlayerStatsPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.stats != widget.stats) {
      final deltas = <StatType, int>{};
      for (final type in StatType.values) {
        final oldVal = oldWidget.stats.getStat(type);
        final newVal = widget.stats.getStat(type);
        if (oldVal != newVal) {
          deltas[type] = newVal - oldVal;
        }
      }
      setState(() => _statDeltas = deltas);
      // Clear deltas after animation
      Future.delayed(const Duration(milliseconds: 900), () {
        if (mounted) {
          setState(() => _statDeltas = {});
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(widget.compact ? 6 : 8),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: TextStyle(
              fontSize: widget.compact ? 11 : 13,
              fontWeight: FontWeight.bold,
              color: AppColor.textPrimary,
            ),
          ),
          SizedBox(height: widget.compact ? 2 : 4),
          ...StatType.values.map(
            (type) => _StatBar(
              type: type,
              value: widget.stats.getStat(type),
              compact: widget.compact,
              delta: _statDeltas[type],
            ),
          ),
          if (!widget.compact) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '合計: ${widget.stats.totalScore}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textSecondary,
                  ),
                ),
                if (widget.stats.isBalanced)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2),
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
    this.delta,
  });

  final StatType type;
  final int value;
  final bool compact;
  final int? delta;

  @override
  Widget build(BuildContext context) {
    final isDanger = value <= 20;
    final isCritical = value <= 10;

    return Padding(
      padding: EdgeInsets.only(bottom: compact ? 1 : 2),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            decoration: BoxDecoration(
              color: isDanger
                  ? AppColor.negative.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                if (isCritical)
                  Icon(type.icon, size: compact ? 12 : 14, color: type.color)
                      .animate(onPlay: (c) => c.repeat(reverse: true))
                      .shake(
                          duration: 600.ms,
                          hz: 4,
                          offset: const Offset(2, 0))
                else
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
                  child: SizedBox(
                    height: compact ? 6 : 10,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(end: value / 100),
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOutCubic,
                        builder: (context, animatedValue, child) {
                          return LinearProgressIndicator(
                            value: animatedValue,
                            backgroundColor: AppColor.surfaceLight,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              value <= 20
                                  ? AppColor.negative
                                  : value <= 40
                                      ? AppColor.warning
                                      : type.color,
                            ),
                          );
                        },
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
                      color: value <= 20
                          ? AppColor.negative
                          : AppColor.textPrimary,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),
          // Floating "+X" / "-X" delta indicator
          if (delta != null)
            Positioned(
              right: compact ? -4 : -2,
              top: compact ? -8 : -10,
              child: _StatDeltaIndicator(delta: delta!),
            ),
        ],
      ),
    );
  }
}

class _StatDeltaIndicator extends StatefulWidget {
  const _StatDeltaIndicator({required this.delta});
  final int delta;

  @override
  State<_StatDeltaIndicator> createState() => _StatDeltaIndicatorState();
}

class _StatDeltaIndicatorState extends State<_StatDeltaIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _opacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slide = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1.5),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = widget.delta > 0;
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _opacity,
        child: Text(
          '${isPositive ? '+' : ''}${widget.delta}',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isPositive ? AppColor.positive : AppColor.negative,
          ),
        ),
      ),
    );
  }
}
