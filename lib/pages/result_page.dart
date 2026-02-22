import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:policy_card_battle/features/battle/entity/battle_result_info.dart';
import 'package:policy_card_battle/features/profile/provider/player_profile_controller.dart';
import 'package:policy_card_battle/features/result/component/result_screen_content.dart';

@RoutePage()
class ResultPage extends ConsumerStatefulWidget {
  const ResultPage({super.key, required this.result});

  final BattleResultInfo result;

  @override
  ConsumerState<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends ConsumerState<ResultPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(playerProfileControllerProvider.notifier)
          .addBattleResult(widget.result);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResultScreenContent(
          result: widget.result,
          onBackToHome: () {
            context.router.popUntilRoot();
          },
        ),
      ),
    );
  }
}
