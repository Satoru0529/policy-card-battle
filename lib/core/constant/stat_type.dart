import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

enum StatType {
  economy('経済', Icons.trending_up, AppColor.statEconomy),
  finance('財政', Icons.account_balance, AppColor.statFinance),
  satisfaction('国民満足度', Icons.sentiment_satisfied, AppColor.statSatisfaction),
  youthSupport('若者支持', Icons.school, AppColor.statYouth),
  elderSupport('高齢者支持', Icons.elderly, AppColor.statElder),
  security('安全保障', Icons.shield, AppColor.statSecurity),
  environment('環境', Icons.eco, AppColor.statEnvironment);

  const StatType(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final Color color;
}
