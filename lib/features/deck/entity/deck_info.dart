import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_info.freezed.dart';
part 'deck_info.g.dart';

@freezed
abstract class DeckInfo with _$DeckInfo {
  const factory DeckInfo({
    required String id,
    required String name,
    required List<String> cardIds,
    required DateTime createdAt,
  }) = _DeckInfo;

  factory DeckInfo.fromJson(Map<String, dynamic> json) =>
      _$DeckInfoFromJson(json);
}
