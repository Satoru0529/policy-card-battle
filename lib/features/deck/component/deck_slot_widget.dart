import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class DeckSlotWidget extends StatelessWidget {
  const DeckSlotWidget({
    super.key,
    required this.index,
    this.card,
    this.onRemove,
  });

  final int index;
  final CardInfo? card;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    if (card == null) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColor.textMuted.withValues(alpha: 0.3),
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(8),
          color: AppColor.surface.withValues(alpha: 0.3),
        ),
        child: Center(
          child: Text(
            '${index + 1}',
            style: TextStyle(
              color: AppColor.textMuted.withValues(alpha: 0.5),
              fontSize: 12,
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onRemove,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColor.surface,
          border: Border.all(
            color: card!.rarity.color.withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: Text(
                  card!.name,
                  style: const TextStyle(
                    fontSize: 9,
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Icon(Icons.close, size: 12, color: AppColor.negative),
          ],
        ),
      ),
    );
  }
}
