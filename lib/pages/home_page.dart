import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/core/router/app_router.dart';
import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/home/component/home_menu_button.dart';
import 'package:policy_card_battle/features/home/component/player_stats_summary.dart';
import 'package:policy_card_battle/features/home/provider/home_controller.dart';

@RoutePage()
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(16),
              // Title
              const Center(
                child: Column(
                  children: [
                    Text(
                      '政策カードバトル',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    Gap(4),
                    Text(
                      'Policy Card Battle',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColor.textMuted,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(24),

              // Player stats
              PlayerStatsSummary(profile: homeState.profile),
              const Gap(24),

              // Menu buttons
              HomeMenuButton(
                icon: Icons.sports_esports,
                label: 'バトル',
                description: 'AIとの政策バトルに挑戦',
                color: AppColor.accent,
                onTap: () => context.router.push(const BattleSetupRoute()),
              ),
              const Gap(12),
              HomeMenuButton(
                icon: Icons.style,
                label: 'デッキ編集',
                description: '${homeState.deckCount}個のデッキ',
                color: AppColor.primary,
                onTap: () => context.router.push(const DeckEditorRoute()),
              ),
              const Gap(12),
              HomeMenuButton(
                icon: Icons.collections_bookmark,
                label: 'カード一覧',
                description: '所持カードを確認',
                color: AppColor.statEnvironment,
                onTap: () {
                  // Navigate to card collection (using card detail for now)
                  context.router.push(const DeckEditorRoute());
                },
              ),
              const Gap(24),

              // Quick info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColor.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '遊び方',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    const Gap(8),
                    _buildTip('1. デッキ編集で20枚のカードを選択'),
                    _buildTip('2. バトルで難易度を選んで対戦開始'),
                    _buildTip('3. 政策カードで7つのステータスを管理'),
                    _buildTip('4. 15ターンで国力スコアを競おう'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: AppColor.textSecondary,
        ),
      ),
    );
  }
}
