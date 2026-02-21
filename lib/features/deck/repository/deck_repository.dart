import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:policy_card_battle/core/exception/app_exception.dart';
import 'package:policy_card_battle/core/repository/local_storage/hive_provider.dart';
import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/core/util/result.dart';
import 'package:policy_card_battle/features/deck/entity/deck_info.dart';

part 'deck_repository.g.dart';

@riverpod
DeckRepository deckRepository(Ref ref) {
  return DeckRepository._(ref.read(deckBoxProvider));
}

class DeckRepository {
  DeckRepository._(this._box);
  final Box<String> _box;

  Result<List<DeckInfo>, Exception> getAllDecks() {
    try {
      Logger.info('start DeckRepository.getAllDecks()');
      final decks = _box.values.map((json) {
        return DeckInfo.fromJson(jsonDecode(json) as Map<String, dynamic>);
      }).toList();
      Logger.debug('finish DeckRepository.getAllDecks() count: ${decks.length}');
      return Success(decks);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(const AppException('デッキの取得に失敗しました'), stackTrace);
    }
  }

  Result<DeckInfo, Exception> getDeckById(String id) {
    try {
      final json = _box.get(id);
      if (json == null) {
        return Failure(const AppException('デッキが見つかりません'), StackTrace.current);
      }
      return Success(
        DeckInfo.fromJson(jsonDecode(json) as Map<String, dynamic>),
      );
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(const AppException('デッキの取得に失敗しました'), stackTrace);
    }
  }

  Result<void, Exception> saveDeck(DeckInfo deck) {
    try {
      Logger.info('start DeckRepository.saveDeck() id: ${deck.id}');
      _box.put(deck.id, jsonEncode(deck.toJson()));
      Logger.debug('finish DeckRepository.saveDeck()');
      return const Success(null);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(const AppException('デッキの保存に失敗しました'), stackTrace);
    }
  }

  Result<void, Exception> deleteDeck(String id) {
    try {
      Logger.info('start DeckRepository.deleteDeck() id: $id');
      _box.delete(id);
      Logger.debug('finish DeckRepository.deleteDeck()');
      return const Success(null);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(const AppException('デッキの削除に失敗しました'), stackTrace);
    }
  }
}
