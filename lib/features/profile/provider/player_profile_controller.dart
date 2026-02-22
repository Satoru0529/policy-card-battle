import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/features/battle/entity/battle_result_info.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';
import 'package:policy_card_battle/core/constant/card_rarity.dart';
import 'package:policy_card_battle/features/profile/entity/player_profile_info.dart';
import 'package:policy_card_battle/features/profile/repository/player_profile_repository.dart';

part 'player_profile_controller.g.dart';

@Riverpod(keepAlive: true)
class PlayerProfileController extends _$PlayerProfileController {
  PlayerProfileRepository get _profileRepository =>
      ref.read(playerProfileRepositoryProvider);

  @override
  PlayerProfileInfo build() {
    final result = _profileRepository.getProfile();
    return result.unwrapOr(const PlayerProfileInfo());
  }

  void addBattleResult(BattleResultInfo result) {
    Logger.info('Adding battle result: ${result.outcome}');
    var profile = state;

    // Update wins and battles
    profile = profile.copyWith(
      totalBattles: profile.totalBattles + 1,
      wins: result.outcome == BattleOutcome.win
          ? profile.wins + 1
          : profile.wins,
    );

    // Add EXP
    var newExp = profile.exp + result.expGained;
    var newLevel = profile.level;

    // Level up check
    while (newExp >= newLevel * 100) {
      newExp -= newLevel * 100;
      newLevel++;
      Logger.info('Level up! New level: $newLevel');
    }

    profile = profile.copyWith(
      level: newLevel,
      exp: newExp,
      rank: _calculateRank(newLevel),
      unlockedCardIds: _calculateUnlockedCards(newLevel),
    );

    state = profile;
    _profileRepository.saveProfile(profile);
  }

  String _calculateRank(int level) {
    if (level >= 10) return 'マスター';
    if (level >= 8) return 'エキスパート';
    if (level >= 5) return 'ベテラン';
    if (level >= 3) return '中堅';
    return 'ルーキー';
  }

  List<String> _calculateUnlockedCards(int level) {
    final allCards = CardMasterData.allCards;
    final unlocked = <String>[];

    for (final card in allCards) {
      final shouldUnlock = switch (card.rarity) {
        CardRarity.common => true,
        CardRarity.rare => level >= 3,
        CardRarity.epic => level >= 8,
        CardRarity.legendary => level >= 10,
      };
      if (shouldUnlock) {
        unlocked.add(card.id);
      }
    }

    return unlocked;
  }
}
