import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/battle/entity/battle_result_info.dart';
import 'package:policy_card_battle/features/result/component/final_stats_comparison.dart';

class ResultScreenContent extends StatelessWidget {
  const ResultScreenContent({
    super.key,
    required this.result,
    required this.onBackToHome,
  });

  final BattleResultInfo result;
  final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Gap(20),
          // Result icon
          AnimatedScale(
            scale: 1.0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.elasticOut,
            child: Icon(
              _outcomeIcon,
              size: 80,
              color: _outcomeColor,
            ),
          ),
          const Gap(16),
          Text(
            _outcomeText,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: _outcomeColor,
            ),
          ),
          const Gap(8),
          Text(
            'ターン ${result.turnsPlayed} で決着',
            style: const TextStyle(
              fontSize: 14,
              color: AppColor.textSecondary,
            ),
          ),
          const Gap(24),

          // Scores
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColor.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ScoreColumn(
                      label: 'あなた',
                      score: result.playerScore,
                      isWinner: result.outcome == BattleOutcome.win,
                    ),
                    const Text(
                      'VS',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textMuted,
                      ),
                    ),
                    _ScoreColumn(
                      label: 'AI',
                      score: result.aiScore,
                      isWinner: result.outcome == BattleOutcome.lose,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Gap(16),

          // Stats comparison
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColor.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'あなた',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColor.primary,
                      ),
                    ),
                    Text(
                      'ステータス比較',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    Text(
                      'AI',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColor.negative,
                      ),
                    ),
                  ],
                ),
                const Gap(12),
                FinalStatsComparison(
                  playerStats: result.playerStats,
                  aiStats: result.aiStats,
                ),
              ],
            ),
          ),
          const Gap(16),

          // EXP gained
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColor.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: AppColor.warning, size: 24),
                const Gap(8),
                Text(
                  '+${result.expGained} EXP',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColor.warning,
                  ),
                ),
              ],
            ),
          ),
          const Gap(24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onBackToHome,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'ホームに戻る',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData get _outcomeIcon => switch (result.outcome) {
        BattleOutcome.win => Icons.emoji_events,
        BattleOutcome.lose => Icons.sentiment_dissatisfied,
        BattleOutcome.draw => Icons.handshake,
      };

  Color get _outcomeColor => switch (result.outcome) {
        BattleOutcome.win => AppColor.warning,
        BattleOutcome.lose => AppColor.negative,
        BattleOutcome.draw => AppColor.textSecondary,
      };

  String get _outcomeText => switch (result.outcome) {
        BattleOutcome.win => '勝利！',
        BattleOutcome.lose => '敗北...',
        BattleOutcome.draw => '引き分け',
      };
}

class _ScoreColumn extends StatelessWidget {
  const _ScoreColumn({
    required this.label,
    required this.score,
    required this.isWinner,
  });

  final String label;
  final int score;
  final bool isWinner;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColor.textSecondary,
          ),
        ),
        const Gap(4),
        Text(
          '$score',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: isWinner ? AppColor.warning : AppColor.textPrimary,
          ),
        ),
        if (isWinner)
          const Icon(Icons.arrow_upward, size: 16, color: AppColor.warning),
      ],
    );
  }
}
