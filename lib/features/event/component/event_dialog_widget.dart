import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';
import 'package:policy_card_battle/features/event/component/event_choice_button.dart';
import 'package:policy_card_battle/features/event/entity/event_choice_info.dart';
import 'package:policy_card_battle/features/event/entity/event_info.dart';

class EventDialogWidget extends StatelessWidget {
  const EventDialogWidget({
    super.key,
    required this.event,
    required this.onChoiceSelected,
  });

  final EventInfo event;
  final void Function(EventChoiceInfo) onChoiceSelected;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColor.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColor.warning.withValues(alpha: 0.5),
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColor.warning.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'イベント発生',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColor.warning,
                ),
              ),
            ),
            const Gap(12),
            Text(
              event.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColor.textPrimary,
              ),
            ),
            const Gap(8),
            Text(
              event.description,
              style: const TextStyle(
                fontSize: 13,
                color: AppColor.textSecondary,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(16),
            EventChoiceButton(
              choice: event.choiceA,
              onTap: () => onChoiceSelected(event.choiceA),
            ),
            const Gap(8),
            EventChoiceButton(
              choice: event.choiceB,
              onTap: () => onChoiceSelected(event.choiceB),
            ),
          ],
        ),
      ),
    );
  }
}
