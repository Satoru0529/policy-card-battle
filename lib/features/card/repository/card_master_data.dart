import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/constant/card_rarity.dart';
import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';

class CardMasterData {
  const CardMasterData._();

  static const String categoryEconomy = '経済政策';
  static const String categorySocial = '社会政策';
  static const String categorySecurity = '安全保障・外交';
  static const String categoryEnvironment = '環境政策';

  static List<CardInfo> get allCards => [
        ...economyCards,
        ...socialCards,
        ...securityCards,
        ...environmentCards,
      ];

  static List<CardInfo> get economyCards => [
        const CardInfo(
          id: 'eco_01',
          name: '大規模減税',
          description: '大幅な減税により経済を刺激するが、財政に大きな負担がかかる。',
          rarity: CardRarity.rare,
          effects: [
            CardEffectInfo(statType: StatType.economy, value: 12),
            CardEffectInfo(statType: StatType.finance, value: -8),
            CardEffectInfo(statType: StatType.satisfaction, value: 5),
          ],
          actionCost: 2,
          category: categoryEconomy,
          flavorText: '「国民の財布を豊かにすれば、経済は自然と回る」',
          icon: Icons.savings,
        ),
        const CardInfo(
          id: 'eco_02',
          name: '公共事業拡大',
          description: 'インフラ整備で雇用を創出するが、環境への影響も。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.economy, value: 5),
            CardEffectInfo(statType: StatType.finance, value: -4),
            CardEffectInfo(statType: StatType.environment, value: -3),
          ],
          actionCost: 1,
          category: categoryEconomy,
          flavorText: '「道路を作れば、人も物も動き出す」',
          icon: Icons.construction,
        ),
        const CardInfo(
          id: 'eco_03',
          name: '規制緩和',
          description: 'ビジネスの自由度を高めるが、環境保護が後回しに。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.economy, value: 7),
            CardEffectInfo(statType: StatType.environment, value: -5),
            CardEffectInfo(statType: StatType.satisfaction, value: 2),
          ],
          actionCost: 1,
          category: categoryEconomy,
          flavorText: '「自由な市場こそが最大の原動力だ」',
          icon: Icons.lock_open,
        ),
        const CardInfo(
          id: 'eco_04',
          name: 'イノベーション投資',
          description: '先端技術への大規模投資。若者に支持されるが、高齢者は不安を感じる。',
          rarity: CardRarity.epic,
          effects: [
            CardEffectInfo(statType: StatType.economy, value: 10),
            CardEffectInfo(statType: StatType.finance, value: -6),
            CardEffectInfo(statType: StatType.youthSupport, value: 8),
            CardEffectInfo(statType: StatType.elderSupport, value: -3),
          ],
          actionCost: 3,
          category: categoryEconomy,
          flavorText: '「未来への投資を恐れてはならない」',
          icon: Icons.rocket_launch,
        ),
        const CardInfo(
          id: 'eco_05',
          name: '消費税増税',
          description: '財政健全化の切り札だが、国民の反発は必至。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.finance, value: 10),
            CardEffectInfo(statType: StatType.satisfaction, value: -8),
            CardEffectInfo(statType: StatType.economy, value: -3),
          ],
          actionCost: 1,
          category: categoryEconomy,
          flavorText: '「痛みを伴う改革もまた必要だ」',
          icon: Icons.receipt_long,
        ),
      ];

  static List<CardInfo> get socialCards => [
        const CardInfo(
          id: 'soc_01',
          name: '年金制度改革',
          description: '将来世代のための改革。若者に支持されるが、高齢者の反発を招く。',
          rarity: CardRarity.rare,
          effects: [
            CardEffectInfo(statType: StatType.finance, value: 6),
            CardEffectInfo(statType: StatType.elderSupport, value: -10),
            CardEffectInfo(statType: StatType.youthSupport, value: 8),
            CardEffectInfo(statType: StatType.satisfaction, value: -3),
          ],
          actionCost: 2,
          category: categorySocial,
          flavorText: '「未来の世代に借金を残すわけにはいかない」',
          icon: Icons.account_balance_wallet,
        ),
        const CardInfo(
          id: 'soc_02',
          name: '子育て支援拡充',
          description: '少子化対策の柱。若い世代からの支持を得る。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.youthSupport, value: 8),
            CardEffectInfo(statType: StatType.finance, value: -4),
            CardEffectInfo(statType: StatType.satisfaction, value: 3),
          ],
          actionCost: 1,
          category: categorySocial,
          flavorText: '「子どもは国の宝だ」',
          icon: Icons.child_care,
        ),
        const CardInfo(
          id: 'soc_03',
          name: '医療費無償化',
          description: '全国民の医療アクセスを改善。財政への負担は大きい。',
          rarity: CardRarity.epic,
          effects: [
            CardEffectInfo(statType: StatType.satisfaction, value: 12),
            CardEffectInfo(statType: StatType.elderSupport, value: 8),
            CardEffectInfo(statType: StatType.finance, value: -15),
            CardEffectInfo(statType: StatType.youthSupport, value: 3),
          ],
          actionCost: 3,
          category: categorySocial,
          flavorText: '「健康は全ての人の権利である」',
          icon: Icons.local_hospital,
        ),
        const CardInfo(
          id: 'soc_04',
          name: '教育改革',
          description: '教育制度を抜本的に見直し、次世代のリーダーを育成。',
          rarity: CardRarity.rare,
          effects: [
            CardEffectInfo(statType: StatType.youthSupport, value: 10),
            CardEffectInfo(statType: StatType.economy, value: 5),
            CardEffectInfo(statType: StatType.finance, value: -7),
          ],
          actionCost: 2,
          category: categorySocial,
          flavorText: '「教育こそが国家百年の計」',
          icon: Icons.menu_book,
        ),
        const CardInfo(
          id: 'soc_05',
          name: '高齢者福祉強化',
          description: '高齢者の生活を手厚く支援。財政を圧迫し、若者世代との対立も。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.elderSupport, value: 10),
            CardEffectInfo(statType: StatType.finance, value: -5),
            CardEffectInfo(statType: StatType.youthSupport, value: -3),
          ],
          actionCost: 1,
          category: categorySocial,
          flavorText: '「お年寄りを大切にする社会は強い」',
          icon: Icons.volunteer_activism,
        ),
      ];

  static List<CardInfo> get securityCards => [
        const CardInfo(
          id: 'sec_01',
          name: '防衛費増額',
          description: '国防力を大幅に強化。財政と環境にコストがかかる。',
          rarity: CardRarity.rare,
          effects: [
            CardEffectInfo(statType: StatType.security, value: 12),
            CardEffectInfo(statType: StatType.finance, value: -8),
            CardEffectInfo(statType: StatType.environment, value: -2),
          ],
          actionCost: 2,
          category: categorySecurity,
          flavorText: '「平和を守るには力が必要だ」',
          icon: Icons.military_tech,
        ),
        const CardInfo(
          id: 'sec_02',
          name: '外交交渉推進',
          description: '対話による安全保障。コストパフォーマンスの高い政策。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.security, value: 5),
            CardEffectInfo(statType: StatType.satisfaction, value: 3),
            CardEffectInfo(statType: StatType.economy, value: 2),
          ],
          actionCost: 1,
          category: categorySecurity,
          flavorText: '「ペンは剣よりも強し」',
          icon: Icons.handshake,
        ),
        const CardInfo(
          id: 'sec_03',
          name: 'サイバーセキュリティ強化',
          description: 'デジタル時代の防衛。経済にもプラスの効果。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.security, value: 7),
            CardEffectInfo(statType: StatType.economy, value: 3),
            CardEffectInfo(statType: StatType.finance, value: -4),
          ],
          actionCost: 1,
          category: categorySecurity,
          flavorText: '「見えない脅威にこそ備えよ」',
          icon: Icons.security,
        ),
        const CardInfo(
          id: 'sec_04',
          name: '国際援助拡大',
          description: '国際社会での信頼を築く。財政負担はあるが多方面にプラス。',
          rarity: CardRarity.rare,
          effects: [
            CardEffectInfo(statType: StatType.satisfaction, value: 5),
            CardEffectInfo(statType: StatType.security, value: 4),
            CardEffectInfo(statType: StatType.finance, value: -6),
            CardEffectInfo(statType: StatType.environment, value: 3),
          ],
          actionCost: 2,
          category: categorySecurity,
          flavorText: '「世界の友人は、最強の同盟者だ」',
          icon: Icons.public,
        ),
        const CardInfo(
          id: 'sec_05',
          name: '緊急事態法制定',
          description: '有事に備えた強力な法律。安全は高まるが、自由は制限される。',
          rarity: CardRarity.legendary,
          effects: [
            CardEffectInfo(statType: StatType.security, value: 18),
            CardEffectInfo(statType: StatType.satisfaction, value: -12),
            CardEffectInfo(statType: StatType.youthSupport, value: -5),
            CardEffectInfo(statType: StatType.elderSupport, value: 3),
          ],
          actionCost: 3,
          category: categorySecurity,
          flavorText: '「国を守るためなら、あらゆる手段を講じる」',
          icon: Icons.gavel,
        ),
      ];

  static List<CardInfo> get environmentCards => [
        const CardInfo(
          id: 'env_01',
          name: '再生可能エネルギー推進',
          description: 'クリーンエネルギーへの大規模転換。若者世代から強い支持。',
          rarity: CardRarity.rare,
          effects: [
            CardEffectInfo(statType: StatType.environment, value: 12),
            CardEffectInfo(statType: StatType.economy, value: -3),
            CardEffectInfo(statType: StatType.finance, value: -5),
            CardEffectInfo(statType: StatType.youthSupport, value: 5),
          ],
          actionCost: 2,
          category: categoryEnvironment,
          flavorText: '「太陽と風が、未来のエネルギーだ」',
          icon: Icons.solar_power,
        ),
        const CardInfo(
          id: 'env_02',
          name: '環境規制強化',
          description: '厳しい環境基準を設定。経済活動に一定の制約。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.environment, value: 8),
            CardEffectInfo(statType: StatType.economy, value: -5),
            CardEffectInfo(statType: StatType.finance, value: 2),
          ],
          actionCost: 1,
          category: categoryEnvironment,
          flavorText: '「地球を守ることは、人を守ること」',
          icon: Icons.factory,
        ),
        const CardInfo(
          id: 'env_03',
          name: 'グリーンインフラ投資',
          description: '環境と経済の両立を目指す大型投資。費用は高いが効果も大きい。',
          rarity: CardRarity.epic,
          effects: [
            CardEffectInfo(statType: StatType.environment, value: 10),
            CardEffectInfo(statType: StatType.economy, value: 8),
            CardEffectInfo(statType: StatType.finance, value: -10),
            CardEffectInfo(statType: StatType.satisfaction, value: 4),
          ],
          actionCost: 3,
          category: categoryEnvironment,
          flavorText: '「グリーンな成長こそ、真の繁栄への道」',
          icon: Icons.forest,
        ),
        const CardInfo(
          id: 'env_04',
          name: '炭素税導入',
          description: 'CO2排出に課税。環境と財政にプラスだが、経済と国民感情にマイナス。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.environment, value: 6),
            CardEffectInfo(statType: StatType.finance, value: 5),
            CardEffectInfo(statType: StatType.economy, value: -4),
            CardEffectInfo(statType: StatType.satisfaction, value: -3),
          ],
          actionCost: 1,
          category: categoryEnvironment,
          flavorText: '「汚染者が負担するのは当然のこと」',
          icon: Icons.co2,
        ),
        const CardInfo(
          id: 'env_05',
          name: '国立公園拡大',
          description: '自然保護区の拡大。環境と国民感情にプラス。',
          rarity: CardRarity.common,
          effects: [
            CardEffectInfo(statType: StatType.environment, value: 7),
            CardEffectInfo(statType: StatType.satisfaction, value: 4),
            CardEffectInfo(statType: StatType.economy, value: -2),
          ],
          actionCost: 1,
          category: categoryEnvironment,
          flavorText: '「自然を守ることは、未来を守ること」',
          icon: Icons.landscape,
        ),
      ];
}
