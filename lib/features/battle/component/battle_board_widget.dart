import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/component/action_points_widget.dart';
import 'package:policy_card_battle/features/battle/component/hand_area_widget.dart';
import 'package:policy_card_battle/features/battle/component/phase_indicator_widget.dart';
import 'package:policy_card_battle/features/battle/component/player_stats_panel.dart';
import 'package:policy_card_battle/features/battle/component/turn_counter_widget.dart';
import 'package:policy_card_battle/features/battle/state/battle_state.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class BattleBoardWidget extends StatelessWidget {
  const BattleBoardWidget({
    super.key,
    required this.battleState,
    required this.onCardPlayed,
    required this.onEndTurn,
  });

  final BattleState battleState;
  final void Function(CardInfo) onCardPlayed;
  final VoidCallback onEndTurn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top bar: turn counter + phase
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TurnCounterWidget(
                currentTurn: battleState.currentTurn,
                maxTurns: battleState.maxTurns,
              ),
              PhaseIndicatorWidget(phase: battleState.currentPhase),
            ],
          ),
        ),

        // AI stats (compact)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: PlayerStatsPanel(
            stats: battleState.aiState.stats,
            label: 'AI',
            compact: true,
          ),
        ),

        const Gap(8),

        // Center: battle log
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColor.surface.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.builder(
              reverse: true,
              itemCount: battleState.battleLog.length,
              itemBuilder: (context, index) {
                final logIndex =
                    battleState.battleLog.length - 1 - index;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    battleState.battleLog[logIndex],
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColor.textSecondary,
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        const Gap(8),

        // Player stats
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: PlayerStatsPanel(
            stats: battleState.playerState.stats,
            label: 'あなた',
          ),
        ),

        const Gap(8),

        // AP + End Turn
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ActionPointsWidget(
                current: battleState.playerState.actionPoints,
              ),
              if (battleState.isPlayerTurn)
                ElevatedButton(
                  onPressed: onEndTurn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                  ),
                  child: const Text('ターン終了'),
                ),
            ],
          ),
        ),

        const Gap(4),

        // Hand area
        HandAreaWidget(
          hand: battleState.playerState.hand,
          actionPoints: battleState.playerState.actionPoints,
          enabled: battleState.isPlayerTurn,
          onCardTap: onCardPlayed,
        ),

        const Gap(8),
      ],
    );
  }
}
