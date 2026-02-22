import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_profile_info.freezed.dart';
part 'player_profile_info.g.dart';

@freezed
abstract class PlayerProfileInfo with _$PlayerProfileInfo {
  const factory PlayerProfileInfo({
    @Default(1) int level,
    @Default(0) int exp,
    @Default('ルーキー') String rank,
    @Default([]) List<String> unlockedCardIds,
    @Default(0) int wins,
    @Default(0) int totalBattles,
  }) = _PlayerProfileInfo;

  const PlayerProfileInfo._();

  factory PlayerProfileInfo.fromJson(Map<String, dynamic> json) =>
      _$PlayerProfileInfoFromJson(json);

  int get expToNextLevel => level * 100;
  double get expProgress => exp / expToNextLevel;
  int get losses => totalBattles - wins;
  double get winRate => totalBattles > 0 ? wins / totalBattles : 0;
}
