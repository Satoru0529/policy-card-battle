import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/constant/game_phase.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';

class PhaseIndicatorWidget extends StatelessWidget {
  const PhaseIndicatorWidget({super.key, required this.phase});

  final GamePhase phase;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Container(
        key: ValueKey(phase),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _phaseColor.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _phaseColor, width: 1),
        ),
        child: Text(
          phase.label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: _phaseColor,
          ),
        ),
      ),
    );
  }

  Color get _phaseColor => switch (phase) {
        GamePhase.drawPhase => AppColor.primary,
        GamePhase.actionPhase => AppColor.accent,
        GamePhase.effectPhase => AppColor.success,
        GamePhase.eventPhase => AppColor.warning,
        GamePhase.endPhase => AppColor.textMuted,
      };
}
