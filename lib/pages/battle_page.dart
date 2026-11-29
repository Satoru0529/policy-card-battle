import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/core/component/async_value_widget.dart';
import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/core/constant/game_phase.dart';
import 'package:policy_card_battle/core/router/app_router.dart';
import 'package:policy_card_battle/features/battle/component/battle_board_widget.dart';
import 'package:policy_card_battle/features/battle/provider/game_controller.dart';
import 'package:policy_card_battle/features/event/component/event_dialog_widget.dart';

@RoutePage()
class BattlePage extends ConsumerStatefulWidget {
  const BattlePage({
    super.key,
    required this.difficulty,
  });

  final AiDifficulty difficulty;

  @override
  ConsumerState<BattlePage> createState() => _BattlePageState();
}

class _BattlePageState extends ConsumerState<BattlePage> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initialized) {
        _initialized = true;
        ref.read(gameControllerProvider.notifier).startBattle(
              difficulty: widget.difficulty,
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final stateAsync = ref.watch(gameControllerProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('バトル中断'),
            content: const Text('バトルを中断してホームに戻りますか？'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('続ける'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('戻る'),
              ),
            ],
          ),
        );
        if (shouldPop == true && context.mounted) {
          context.router.popUntilRoot();
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: stateAsync.whenWidget(
            data: (battleState) {
              // Show result page when battle is over
              if (battleState.isBattleOver &&
                  battleState.battleResult != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.router.replace(
                    ResultRoute(result: battleState.battleResult!),
                  );
                });
                return const Center(child: CircularProgressIndicator());
              }

              // Show event dialog
              if (battleState.currentPhase == GamePhase.eventPhase &&
                  battleState.currentEvent != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => EventDialogWidget(
                      event: battleState.currentEvent!,
                      onChoiceSelected: (choice) {
                        HapticFeedback.mediumImpact();
                        Navigator.of(context).pop();
                        ref
                            .read(gameControllerProvider.notifier)
                            .selectEventChoice(choice);
                      },
                    ),
                  );
                });
              }

              return BattleBoardWidget(
                battleState: battleState,
                onCardPlayed: (card) {
                  ref.read(gameControllerProvider.notifier).playCard(card);
                },
                onEndTurn: () {
                  ref.read(gameControllerProvider.notifier).endPlayerTurn();
                },
                onAiActionAdvance: () {
                  ref
                      .read(gameControllerProvider.notifier)
                      .advanceAiAction();
                },
                onCardBannerDismissed: () {
                  ref
                      .read(gameControllerProvider.notifier)
                      .clearLastPlayedCard();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
