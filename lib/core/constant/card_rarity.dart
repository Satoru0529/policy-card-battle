import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

enum CardRarity {
  common('コモン', AppColor.rarityCommon),
  rare('レア', AppColor.rarityRare),
  epic('エピック', AppColor.rarityEpic),
  legendary('レジェンダリー', AppColor.rarityLegendary);

  const CardRarity(this.label, this.color);
  final String label;
  final Color color;
}
