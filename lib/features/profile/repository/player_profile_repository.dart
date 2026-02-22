import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/exception/app_exception.dart';
import 'package:policy_card_battle/core/repository/local_storage/hive_provider.dart';
import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/core/util/result.dart';
import 'package:policy_card_battle/features/profile/entity/player_profile_info.dart';

part 'player_profile_repository.g.dart';

@riverpod
PlayerProfileRepository playerProfileRepository(Ref ref) {
  return PlayerProfileRepository._(ref.read(profileBoxProvider));
}

class PlayerProfileRepository {
  PlayerProfileRepository._(this._box);
  final Box<String> _box;

  static const String _profileKey = 'player_profile';

  Result<PlayerProfileInfo, Exception> getProfile() {
    try {
      Logger.info('start PlayerProfileRepository.getProfile()');
      final json = _box.get(_profileKey);
      if (json == null) {
        return const Success(PlayerProfileInfo());
      }
      return Success(
        PlayerProfileInfo.fromJson(
          jsonDecode(json) as Map<String, dynamic>,
        ),
      );
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(
        const AppException('プロフィールの取得に失敗しました'),
        stackTrace,
      );
    }
  }

  Result<void, Exception> saveProfile(PlayerProfileInfo profile) {
    try {
      Logger.info('start PlayerProfileRepository.saveProfile()');
      _box.put(_profileKey, jsonEncode(profile.toJson()));
      return const Success(null);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(
        const AppException('プロフィールの保存に失敗しました'),
        stackTrace,
      );
    }
  }
}
