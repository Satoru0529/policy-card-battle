import 'dart:math';

import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/features/battle/entity/active_effect_info.dart';
import 'package:policy_card_battle/features/battle/entity/battle_result_info.dart';
import 'package:policy_card_battle/features/battle/entity/nation_stats_info.dart';
import 'package:policy_card_battle/features/battle/entity/player_state_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class BattleLogicRepository {
  const BattleLogicRepository();

  PlayerStateInfo initializeBattle(List<CardInfo> deckCards) {
    Logger.info('start BattleLogicRepository.initializeBattle()');
    final shuffled = List<CardInfo>.from(deckCards)..shuffle(Random());
    final hand = shuffled.take(5).toList();
    final remaining = shuffled.skip(5).toList();

    return PlayerStateInfo(
      hand: hand,
      deck: remaining,
      actionPoints: 3,
    );
  }

  PlayerStateInfo drawCards(PlayerStateInfo playerState, {int count = 1}) {
    var deck = List<CardInfo>.from(playerState.deck);
    var hand = List<CardInfo>.from(playerState.hand);
    var discardPile = List<CardInfo>.from(playerState.discardPile);

    for (var i = 0; i < count; i++) {
      if (hand.length >= playerState.maxHandSize) break;

      if (deck.isEmpty && discardPile.isNotEmpty) {
        deck = List<CardInfo>.from(discardPile)..shuffle(Random());
        discardPile = [];
        Logger.debug('Reshuffled discard pile into deck');
      }

      if (deck.isNotEmpty) {
        hand.add(deck.removeAt(0));
      }
    }

    return playerState.copyWith(
      hand: hand,
      deck: deck,
      discardPile: discardPile,
    );
  }

  ({PlayerStateInfo playerState, NationStatsInfo stats}) applyCardEffects(
    PlayerStateInfo playerState,
    CardInfo card,
  ) {
    Logger.info('Applying card: ${card.name}');
    final newHand = List<CardInfo>.from(playerState.hand)
      ..removeWhere((c) => c.id == card.id);
    final newDiscard = [...playerState.discardPile, card];

    var stats = playerState.stats.applyEffects(card.effects);

    PlayerStateInfo newPlayerState;
    if (card.duration > 0) {
      final activeEffect = ActiveEffectInfo(
        cardId: card.id,
        effects: card.effects,
        remainingTurns: card.duration,
      );
      newPlayerState = playerState.copyWith(
        hand: newHand,
        discardPile: newDiscard,
        actionPoints: playerState.actionPoints - card.actionCost,
        activeEffects: [...playerState.activeEffects, activeEffect],
        stats: stats,
      );
    } else {
      newPlayerState = playerState.copyWith(
        hand: newHand,
        discardPile: newDiscard,
        actionPoints: playerState.actionPoints - card.actionCost,
        stats: stats,
      );
    }

    return (playerState: newPlayerState, stats: stats);
  }

  PlayerStateInfo processActiveEffects(PlayerStateInfo playerState) {
    if (playerState.activeEffects.isEmpty) return playerState;

    var stats = playerState.stats;
    final remainingEffects = <ActiveEffectInfo>[];

    for (final effect in playerState.activeEffects) {
      stats = stats.applyEffects(effect.effects);
      final remaining = effect.remainingTurns - 1;
      if (remaining > 0) {
        remainingEffects.add(effect.copyWith(remainingTurns: remaining));
      }
    }

    return playerState.copyWith(
      stats: stats,
      activeEffects: remainingEffects,
    );
  }

  BattleResultInfo? checkBattleEnd({
    required PlayerStateInfo playerState,
    required PlayerStateInfo aiState,
    required int currentTurn,
    required int maxTurns,
  }) {
    // Check if any stat hit 0
    if (playerState.stats.hasZeroStat) {
      return _createResult(
        outcome: BattleOutcome.lose,
        playerState: playerState,
        aiState: aiState,
        turnsPlayed: currentTurn,
      );
    }
    if (aiState.stats.hasZeroStat) {
      return _createResult(
        outcome: BattleOutcome.win,
        playerState: playerState,
        aiState: aiState,
        turnsPlayed: currentTurn,
      );
    }

    // Check if max turns reached
    if (currentTurn >= maxTurns) {
      final playerScore = playerState.stats.finalScore;
      final aiScore = aiState.stats.finalScore;

      BattleOutcome outcome;
      if (playerScore > aiScore) {
        outcome = BattleOutcome.win;
      } else if (playerScore < aiScore) {
        outcome = BattleOutcome.lose;
      } else {
        outcome = BattleOutcome.draw;
      }

      return _createResult(
        outcome: outcome,
        playerState: playerState,
        aiState: aiState,
        turnsPlayed: currentTurn,
      );
    }

    return null;
  }

  BattleResultInfo _createResult({
    required BattleOutcome outcome,
    required PlayerStateInfo playerState,
    required PlayerStateInfo aiState,
    required int turnsPlayed,
  }) {
    final expGained = _calculateExp(outcome, turnsPlayed);
    return BattleResultInfo(
      outcome: outcome,
      playerStats: playerState.stats,
      aiStats: aiState.stats,
      playerScore: playerState.stats.finalScore,
      aiScore: aiState.stats.finalScore,
      turnsPlayed: turnsPlayed,
      expGained: expGained,
    );
  }

  int _calculateExp(BattleOutcome outcome, int turnsPlayed) {
    int base = switch (outcome) {
      BattleOutcome.win => 100,
      BattleOutcome.lose => 40,
      BattleOutcome.draw => 60,
    };
    return base + (turnsPlayed * 10);
  }
}
