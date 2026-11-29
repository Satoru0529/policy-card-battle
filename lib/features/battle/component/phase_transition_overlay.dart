import 'package:flutter/material.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class PhaseTransitionOverlay extends StatelessWidget {
  const PhaseTransitionOverlay({
    super.key,
    required this.turnNumber,
    required this.maxTurns,
    required this.onComplete,
  });

  final int turnNumber;
  final int maxTurns;
  final VoidCallback onComplete;

  bool get _isFinalTurn => turnNumber >= maxTurns;
  bool get _isLateTurn => turnNumber >= 11;

  Color get _accentColor {
    if (_isFinalTurn) return AppColor.negative;
    if (_isLateTurn) return AppColor.warning;
    return AppColor.primary;
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          color: Colors.black.withValues(alpha: 0.4),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _isFinalTurn ? '最終ターン' : 'ターン $turnNumber',
                style: TextStyle(
                  fontSize: _isFinalTurn ? 32 : 28,
                  fontWeight: FontWeight.bold,
                  color: _accentColor,
                  shadows: [
                    Shadow(
                      color: _accentColor.withValues(alpha: 0.5),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
              if (_isLateTurn && !_isFinalTurn) ...[
                const SizedBox(height: 4),
                Text(
                  '残り ${maxTurns - turnNumber} ターン',
                  style: TextStyle(
                    fontSize: 14,
                    color: _accentColor.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ],
          )
              .animate(onComplete: (_) => onComplete())
              .fadeIn(duration: 200.ms)
              .scale(
                begin: const Offset(0.9, 0.9),
                end: const Offset(1.0, 1.0),
                duration: 200.ms,
              )
              .then(delay: 600.ms)
              .fadeOut(duration: 300.ms),
        ),
      ),
    );
  }
}
