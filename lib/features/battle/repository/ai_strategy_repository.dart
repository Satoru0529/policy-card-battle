import 'dart:math';

import 'package:policy_card_battle/core/constant/ai_difficulty.dart';
import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/features/battle/entity/player_state_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';

class AiStrategyRepository {
  const AiStrategyRepository();

  List<CardInfo> buildAiDeck() {
    final allCards = CardMasterData.allCards;
    final shuffled = List<CardInfo>.from(allCards)..shuffle(Random());
    return shuffled.take(20).toList();
  }

  List<CardInfo> selectCardsToPlay(
    PlayerStateInfo aiState,
    AiDifficulty difficulty,
  ) {
    Logger.info('AI selecting cards with difficulty: ${difficulty.label}');
    return switch (difficulty) {
      AiDifficulty.easy => _easyStrategy(aiState),
      AiDifficulty.normal => _normalStrategy(aiState),
      AiDifficulty.hard => _hardStrategy(aiState),
    };
  }

  List<CardInfo> _easyStrategy(PlayerStateInfo aiState) {
    if (aiState.hand.isEmpty) return [];
    final playable = aiState.hand
        .where((c) => c.actionCost <= aiState.actionPoints)
        .toList();
    if (playable.isEmpty) return [];
    playable.shuffle(Random());
    return [playable.first];
  }

  List<CardInfo> _normalStrategy(PlayerStateInfo aiState) {
    if (aiState.hand.isEmpty) return [];

    // Find weakest stat
    final stats = aiState.stats;
    StatType weakest = StatType.economy;
    int weakestValue = stats.economy;
    for (final entry in stats.allStats) {
      if (entry.value < weakestValue) {
        weakestValue = entry.value;
        weakest = entry.key;
      }
    }

    // Pick a card that boosts the weakest stat
    final playable = aiState.hand
        .where((c) => c.actionCost <= aiState.actionPoints)
        .toList();
    if (playable.isEmpty) return [];

    final boosters = playable.where((card) {
      return card.effects.any(
        (e) => e.statType == weakest && e.value > 0,
      );
    }).toList();

    if (boosters.isNotEmpty) {
      boosters.sort((a, b) {
        final aBoost = a.effects
            .where((e) => e.statType == weakest && e.value > 0)
            .fold(0, (sum, e) => sum + e.value);
        final bBoost = b.effects
            .where((e) => e.statType == weakest && e.value > 0)
            .fold(0, (sum, e) => sum + e.value);
        return bBoost.compareTo(aBoost);
      });
      return [boosters.first];
    }

    return [playable[Random().nextInt(playable.length)]];
  }

  List<CardInfo> _hardStrategy(PlayerStateInfo aiState) {
    if (aiState.hand.isEmpty) return [];

    final playable = aiState.hand
        .where((c) => c.actionCost <= aiState.actionPoints)
        .toList();
    if (playable.isEmpty) return [];

    // Maximize total score gain
    playable.sort((a, b) {
      final aNet = a.effects.fold(0, (sum, e) => sum + e.value);
      final bNet = b.effects.fold(0, (sum, e) => sum + e.value);
      return bNet.compareTo(aNet);
    });

    // Play multiple cards if possible (greedy)
    final result = <CardInfo>[];
    var remainingAp = aiState.actionPoints;
    for (final card in playable) {
      if (card.actionCost <= remainingAp) {
        result.add(card);
        remainingAp -= card.actionCost;
        if (remainingAp <= 0) break;
      }
    }
    return result;
  }
}
