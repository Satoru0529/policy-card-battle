import 'package:flutter/material.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class ActionPointsWidget extends StatefulWidget {
  const ActionPointsWidget({
    super.key,
    required this.current,
    this.max = 3,
  });

  final int current;
  final int max;

  @override
  State<ActionPointsWidget> createState() => _ActionPointsWidgetState();
}

class _ActionPointsWidgetState extends State<ActionPointsWidget> {
  int _previousCurrent = -1;

  @override
  void initState() {
    super.initState();
    _previousCurrent = widget.current;
  }

  @override
  void didUpdateWidget(ActionPointsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _previousCurrent = oldWidget.current;
  }

  @override
  Widget build(BuildContext context) {
    final justConsumed =
        _previousCurrent > widget.current && _previousCurrent >= 0;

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
        ...List.generate(widget.max, (i) {
          final isFilled = i < widget.current;
          final wasJustConsumed =
              justConsumed && i >= widget.current && i < _previousCurrent;

          Widget dot = AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.only(right: 2),
            child: Icon(
              isFilled ? Icons.circle : Icons.circle_outlined,
              size: 16,
              color: isFilled ? AppColor.accent : AppColor.textMuted,
            ),
          );

          if (wasJustConsumed) {
            dot = dot
                .animate()
                .scale(
                  begin: const Offset(1.3, 1.3),
                  end: const Offset(1.0, 1.0),
                  duration: 300.ms,
                  curve: Curves.easeOut,
                )
                .fadeIn(duration: 200.ms);
          }

          return dot;
        }),
        if (widget.current == 0)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: const Text(
              'なし',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: AppColor.warning,
              ),
            )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .fade(begin: 0.5, end: 1.0, duration: 800.ms),
          ),
      ],
    );
  }
}
