import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';

part 'nation_stats_info.freezed.dart';

@freezed
abstract class NationStatsInfo with _$NationStatsInfo {
  const factory NationStatsInfo({
    @Default(50) int economy,
    @Default(50) int finance,
    @Default(50) int satisfaction,
    @Default(50) int youthSupport,
    @Default(50) int elderSupport,
    @Default(50) int security,
    @Default(50) int environment,
  }) = _NationStatsInfo;

  const NationStatsInfo._();

  int getStat(StatType type) {
    return switch (type) {
      StatType.economy => economy,
      StatType.finance => finance,
      StatType.satisfaction => satisfaction,
      StatType.youthSupport => youthSupport,
      StatType.elderSupport => elderSupport,
      StatType.security => security,
      StatType.environment => environment,
    };
  }

  NationStatsInfo applyStat(StatType type, int value) {
    int clamp(int current, int delta) => (current + delta).clamp(0, 100);
    return switch (type) {
      StatType.economy => copyWith(economy: clamp(economy, value)),
      StatType.finance => copyWith(finance: clamp(finance, value)),
      StatType.satisfaction =>
        copyWith(satisfaction: clamp(satisfaction, value)),
      StatType.youthSupport =>
        copyWith(youthSupport: clamp(youthSupport, value)),
      StatType.elderSupport =>
        copyWith(elderSupport: clamp(elderSupport, value)),
      StatType.security => copyWith(security: clamp(security, value)),
      StatType.environment => copyWith(environment: clamp(environment, value)),
    };
  }

  NationStatsInfo applyEffects(List<CardEffectInfo> effects) {
    var stats = this;
    for (final effect in effects) {
      stats = stats.applyStat(effect.statType, effect.value);
    }
    return stats;
  }

  int get totalScore =>
      economy +
      finance +
      satisfaction +
      youthSupport +
      elderSupport +
      security +
      environment;

  int get minStat => [
        economy,
        finance,
        satisfaction,
        youthSupport,
        elderSupport,
        security,
        environment,
      ].reduce(min);

  bool get hasZeroStat => minStat <= 0;

  bool get isBalanced =>
      economy >= 30 &&
      finance >= 30 &&
      satisfaction >= 30 &&
      youthSupport >= 30 &&
      elderSupport >= 30 &&
      security >= 30 &&
      environment >= 30;

  int get finalScore => totalScore + (isBalanced ? 50 : 0);

  List<MapEntry<StatType, int>> get allStats => [
        MapEntry(StatType.economy, economy),
        MapEntry(StatType.finance, finance),
        MapEntry(StatType.satisfaction, satisfaction),
        MapEntry(StatType.youthSupport, youthSupport),
        MapEntry(StatType.elderSupport, elderSupport),
        MapEntry(StatType.security, security),
        MapEntry(StatType.environment, environment),
      ];
}
