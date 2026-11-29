import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/component/action_points_widget.dart';
import 'package:policy_card_battle/features/battle/component/ai_action_presenter.dart';
import 'package:policy_card_battle/features/battle/component/battle_log_sheet.dart';
import 'package:policy_card_battle/features/battle/component/card_played_banner.dart';
import 'package:policy_card_battle/features/battle/component/hand_area_widget.dart';
import 'package:policy_card_battle/features/battle/component/phase_indicator_widget.dart';
import 'package:policy_card_battle/features/battle/component/phase_transition_overlay.dart';
import 'package:policy_card_battle/features/battle/component/player_stats_panel.dart';
import 'package:policy_card_battle/features/battle/component/score_comparison_bar.dart';
import 'package:policy_card_battle/features/battle/component/turn_counter_widget.dart';
import 'package:policy_card_battle/features/battle/state/battle_state.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class BattleBoardWidget extends StatefulWidget {
  const BattleBoardWidget({
    super.key,
    required this.battleState,
    required this.onCardPlayed,
    required this.onEndTurn,
    required this.onAiActionAdvance,
    required this.onCardBannerDismissed,
  });

  final BattleState battleState;
  final void Function(CardInfo) onCardPlayed;
  final VoidCallback onEndTurn;
  final VoidCallback onAiActionAdvance;
  final VoidCallback onCardBannerDismissed;

  @override
  State<BattleBoardWidget> createState() => _BattleBoardWidgetState();
}

class _BattleBoardWidgetState extends State<BattleBoardWidget> {
  bool _showPhaseOverlay = false;
  int _lastTurnShown = 0;

  @override
  void didUpdateWidget(BattleBoardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Trigger phase overlay on new turn
    if (widget.battleState.currentTurn != oldWidget.battleState.currentTurn &&
        widget.battleState.currentTurn > _lastTurnShown) {
      _lastTurnShown = widget.battleState.currentTurn;
      setState(() => _showPhaseOverlay = true);
    }
  }

  bool get _isLateTurn => widget.battleState.currentTurn >= 11;

  @override
  Widget build(BuildContext context) {
    final bs = widget.battleState;

    return Stack(
      children: [
        // Main battle layout
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          decoration: BoxDecoration(
            border: _isLateTurn
                ? Border.all(
                    color: bs.currentTurn >= bs.maxTurns
                        ? AppColor.negative.withValues(alpha: 0.4)
                        : AppColor.warning.withValues(alpha: 0.3),
                    width: 2,
                  )
                : null,
          ),
          child: Column(
            children: [
              // Top bar: turn counter + turn banner + phase + log
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    TurnCounterWidget(
                      currentTurn: bs.currentTurn,
                      maxTurns: bs.maxTurns,
                    ),
                    const Gap(6),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Text(
                          bs.isPlayerTurn ? 'あなたのターン' : 'AIのターン',
                          key: ValueKey(bs.isPlayerTurn),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: bs.isPlayerTurn
                                ? AppColor.primary
                                : AppColor.negative,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const Gap(4),
                    PhaseIndicatorWidget(phase: bs.currentPhase),
                    const Gap(4),
                    BattleLogButton(logs: bs.battleLog),
                  ],
                ),
              ),

              // AI stats (compact)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: PlayerStatsPanel(
                  stats: bs.aiState.stats,
                  label: 'AI',
                  compact: true,
                ),
              ),

              const Gap(4),

              // Center: context stage (compact single-row layout)
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColor.surface.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Score comparison bar
                      ScoreComparisonBar(
                        playerScore: bs.playerState.stats.totalScore,
                        aiScore: bs.aiState.stats.totalScore,
                      ),
                      const Gap(6),
                      // Deck / Discard + recent action in one row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _InfoChip(
                            icon: Icons.style,
                            label: '山札',
                            value: '${bs.playerState.deck.length}',
                          ),
                          const Gap(12),
                          _InfoChip(
                            icon: Icons.layers,
                            label: '捨て札',
                            value: '${bs.playerState.discardPile.length}',
                          ),
                        ],
                      ),
                      if (bs.battleLog.isNotEmpty) ...[
                        const Gap(4),
                        Text(
                          bs.battleLog.last,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColor.textMuted,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              const Gap(4),

              // Player stats
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: PlayerStatsPanel(
                  stats: bs.playerState.stats,
                  label: 'あなた',
                ),
              ),

              const Gap(4),

              // AP + End Turn
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ActionPointsWidget(
                      current: bs.playerState.actionPoints,
                    ),
                    if (bs.isPlayerTurn)
                      SizedBox(
                        height: 34,
                        child: ElevatedButton(
                          onPressed: widget.onEndTurn,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 0,
                            ),
                          ),
                          child: const Text(
                            'ターン終了',
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const Gap(2),

              // Hand area
              HandAreaWidget(
                hand: bs.playerState.hand,
                actionPoints: bs.playerState.actionPoints,
                enabled: bs.isPlayerTurn,
                onCardTap: widget.onCardPlayed,
              ),

              const Gap(4),
            ],
          ),
        ),

        // Overlay: Card played banner
        if (bs.lastPlayedCard != null)
          CardPlayedBanner(
            key: ValueKey('banner_${bs.lastPlayedCard!.id}'),
            card: bs.lastPlayedCard!,
            onComplete: widget.onCardBannerDismissed,
          ),

        // Overlay: AI action presenter
        if (bs.currentAiAction != null)
          AiActionPresenter(
            key: ValueKey('ai_${bs.currentAiAction!.card.id}'),
            action: bs.currentAiAction!,
            onComplete: widget.onAiActionAdvance,
          ),

        // Overlay: Phase transition
        if (_showPhaseOverlay)
          PhaseTransitionOverlay(
            turnNumber: bs.currentTurn,
            maxTurns: bs.maxTurns,
            onComplete: () {
              if (mounted) {
                setState(() => _showPhaseOverlay = false);
              }
            },
          ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColor.textMuted),
        const SizedBox(width: 4),
        Text(
          '$label: $value',
          style: const TextStyle(
            fontSize: 11,
            color: AppColor.textSecondary,
          ),
        ),
      ],
    );
  }
}
