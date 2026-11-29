import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class BattleLogButton extends StatelessWidget {
  const BattleLogButton({
    super.key,
    required this.logs,
  });

  final List<String> logs;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => _showLogSheet(context),
      icon: const Icon(Icons.list_alt, size: 20),
      color: AppColor.textMuted,
      tooltip: 'バトルログ',
      style: IconButton.styleFrom(
        backgroundColor: AppColor.surface,
        padding: const EdgeInsets.all(8),
      ),
    );
  }

  void _showLogSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => _LogSheetContent(logs: logs),
    );
  }
}

class _LogSheetContent extends StatelessWidget {
  const _LogSheetContent({required this.logs});

  final List<String> logs;

  Color _logColor(String log) {
    if (log.contains('AI')) return AppColor.negative;
    if (log.contains('プレイ') || log.contains('プレイヤー')) {
      return AppColor.primary;
    }
    if (log.contains('イベント')) return AppColor.warning;
    return AppColor.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.5,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: AppColor.textMuted,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              'バトルログ',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColor.textPrimary,
              ),
            ),
          ),
          const Divider(color: AppColor.surfaceLight),
          Flexible(
            child: ListView.builder(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: logs.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 24,
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 9,
                            color: AppColor.textMuted,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          logs[index],
                          style: TextStyle(
                            fontSize: 12,
                            color: _logColor(logs[index]),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
