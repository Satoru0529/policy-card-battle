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

  bool get _isLateTurn => currentTurn >= 11;
  bool get _isFinalTurn => currentTurn >= maxTurns;

  Color get _turnColor {
    if (_isFinalTurn) return AppColor.negative;
    if (_isLateTurn) return AppColor.warning;
    return AppColor.textPrimary;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _isFinalTurn
            ? AppColor.negative.withValues(alpha: 0.15)
            : _isLateTurn
                ? AppColor.warning.withValues(alpha: 0.1)
                : AppColor.surface,
        borderRadius: BorderRadius.circular(16),
        border: _isLateTurn
            ? Border.all(
                color: _turnColor.withValues(alpha: 0.5),
                width: 1,
              )
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _isFinalTurn ? Icons.warning_amber : Icons.flag,
            size: 14,
            color: _turnColor,
          ),
          const SizedBox(width: 4),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: Text(
              'ターン $currentTurn / $maxTurns',
              key: ValueKey(currentTurn),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: _turnColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
