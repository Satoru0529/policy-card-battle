import 'package:policy_card_battle/core/exception/app_exception.dart';
import 'package:policy_card_battle/core/util/log/logger.dart';
import 'package:policy_card_battle/core/util/result.dart';
import 'package:policy_card_battle/features/card/entity/card_info.dart';
import 'package:policy_card_battle/features/card/repository/card_master_data.dart';

class CardMasterRepository {
  const CardMasterRepository();

  Result<List<CardInfo>, Exception> getAllCards() {
    try {
      Logger.info('start CardMasterRepository.getAllCards()');
      final cards = CardMasterData.allCards;
      Logger.debug('finish CardMasterRepository.getAllCards() count: ${cards.length}');
      return Success(cards);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(const AppException('カードデータの取得に失敗しました'), stackTrace);
    }
  }

  Result<CardInfo, Exception> getCardById(String id) {
    try {
      final cards = CardMasterData.allCards;
      final card = cards.firstWhere(
        (c) => c.id == id,
        orElse: () => throw const AppException('カードが見つかりません'),
      );
      return Success(card);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(
        e is AppException ? e : const AppException('カードの取得に失敗しました'),
        stackTrace,
      );
    }
  }

  Result<List<CardInfo>, Exception> getCardsByIds(List<String> ids) {
    try {
      final allCards = CardMasterData.allCards;
      final cards = ids.map((id) {
        return allCards.firstWhere(
          (c) => c.id == id,
          orElse: () => throw AppException('カードID: $id が見つかりません'),
        );
      }).toList();
      return Success(cards);
    } catch (e, stackTrace) {
      Logger.error(e);
      return Failure(
        e is AppException ? e : const AppException('カードの取得に失敗しました'),
        stackTrace,
      );
    }
  }
}
