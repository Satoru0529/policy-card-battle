import 'package:policy_card_battle/core/constant/stat_type.dart';
import 'package:policy_card_battle/features/card/entity/card_effect_info.dart';
import 'package:policy_card_battle/features/event/entity/event_choice_info.dart';
import 'package:policy_card_battle/features/event/entity/event_info.dart';

class EventMasterData {
  const EventMasterData._();

  static List<EventInfo> get allEvents => [
        const EventInfo(
          id: 'evt_01',
          name: '自然災害',
          description: '大規模な自然災害が発生しました。国家として迅速な対応が求められています。',
          choiceA: EventChoiceInfo(
            label: '緊急予算投入',
            description: '国庫から緊急予算を拠出し、被災地を全面支援する。',
            effects: [
              CardEffectInfo(statType: StatType.finance, value: -10),
              CardEffectInfo(statType: StatType.satisfaction, value: 5),
              CardEffectInfo(statType: StatType.security, value: 3),
            ],
          ),
          choiceB: EventChoiceInfo(
            label: '自力復興',
            description: '地域の自助努力に任せ、国家予算を温存する。',
            effects: [
              CardEffectInfo(statType: StatType.satisfaction, value: -8),
              CardEffectInfo(statType: StatType.finance, value: 2),
            ],
          ),
        ),
        const EventInfo(
          id: 'evt_02',
          name: '外交危機',
          description: '隣国との間に深刻な外交問題が発生しました。',
          choiceA: EventChoiceInfo(
            label: '対話で解決',
            description: '外交チャンネルを通じて平和的解決を目指す。',
            effects: [
              CardEffectInfo(statType: StatType.security, value: 5),
              CardEffectInfo(statType: StatType.economy, value: 3),
              CardEffectInfo(statType: StatType.satisfaction, value: 2),
            ],
          ),
          choiceB: EventChoiceInfo(
            label: '強硬姿勢',
            description: '国家の威信をかけ、断固たる姿勢で臨む。',
            effects: [
              CardEffectInfo(statType: StatType.security, value: 10),
              CardEffectInfo(statType: StatType.economy, value: -5),
              CardEffectInfo(statType: StatType.satisfaction, value: -3),
            ],
          ),
        ),
        const EventInfo(
          id: 'evt_03',
          name: 'テクノロジーブレイクスルー',
          description: '画期的な技術革新が起きました。その活用方法が問われています。',
          choiceA: EventChoiceInfo(
            label: '国家主導',
            description: '政府が主導して技術開発を推進する。',
            effects: [
              CardEffectInfo(statType: StatType.economy, value: 10),
              CardEffectInfo(statType: StatType.youthSupport, value: 5),
              CardEffectInfo(statType: StatType.finance, value: -8),
            ],
          ),
          choiceB: EventChoiceInfo(
            label: '民間委託',
            description: '民間企業に技術開発を委ね、市場原理に任せる。',
            effects: [
              CardEffectInfo(statType: StatType.economy, value: 5),
              CardEffectInfo(statType: StatType.finance, value: 3),
            ],
          ),
        ),
        const EventInfo(
          id: 'evt_04',
          name: '少子化危機',
          description: '出生率が過去最低を記録しました。抜本的な対策が必要です。',
          choiceA: EventChoiceInfo(
            label: '大規模支援',
            description: '子育て・教育への大規模な財政支援を行う。',
            effects: [
              CardEffectInfo(statType: StatType.youthSupport, value: 10),
              CardEffectInfo(statType: StatType.finance, value: -8),
              CardEffectInfo(statType: StatType.satisfaction, value: 3),
            ],
          ),
          choiceB: EventChoiceInfo(
            label: '移民政策',
            description: '移民の受け入れを拡大し、人口減少に対処する。',
            effects: [
              CardEffectInfo(statType: StatType.economy, value: 5),
              CardEffectInfo(statType: StatType.elderSupport, value: -5),
              CardEffectInfo(statType: StatType.youthSupport, value: 3),
            ],
          ),
        ),
        const EventInfo(
          id: 'evt_05',
          name: 'パンデミック',
          description: '新たな感染症が世界的に流行。国家の対応が試されます。',
          choiceA: EventChoiceInfo(
            label: 'ロックダウン',
            description: '厳格な行動制限で感染拡大を防ぐ。',
            effects: [
              CardEffectInfo(statType: StatType.satisfaction, value: -10),
              CardEffectInfo(statType: StatType.security, value: 8),
              CardEffectInfo(statType: StatType.economy, value: -8),
              CardEffectInfo(statType: StatType.environment, value: 5),
            ],
          ),
          choiceB: EventChoiceInfo(
            label: '経済優先',
            description: '経済活動を維持しながら、最小限の規制で対応する。',
            effects: [
              CardEffectInfo(statType: StatType.economy, value: 5),
              CardEffectInfo(statType: StatType.satisfaction, value: -3),
              CardEffectInfo(statType: StatType.security, value: -5),
              CardEffectInfo(statType: StatType.elderSupport, value: -8),
            ],
          ),
        ),
        const EventInfo(
          id: 'evt_06',
          name: '環境問題国際会議',
          description: '国際的な環境サミットが開催されます。どのような姿勢で臨みますか？',
          choiceA: EventChoiceInfo(
            label: '野心的目標',
            description: '世界をリードする高い環境目標を掲げる。',
            effects: [
              CardEffectInfo(statType: StatType.environment, value: 12),
              CardEffectInfo(statType: StatType.economy, value: -5),
              CardEffectInfo(statType: StatType.satisfaction, value: 5),
            ],
          ),
          choiceB: EventChoiceInfo(
            label: '慎重対応',
            description: '現実的な目標を設定し、経済への影響を最小限にする。',
            effects: [
              CardEffectInfo(statType: StatType.environment, value: 3),
              CardEffectInfo(statType: StatType.economy, value: 2),
            ],
          ),
        ),
      ];
}
