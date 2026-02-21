import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:policy_card_battle/core/provider/global_overlay_controller.dart';

mixin LoadingMixin<T> on AutoDisposeAsyncNotifier<T> {
  Future<R?> withGlobalLoading<R>(
    Future<R> Function() operation, {
    String errorTitle = 'エラー',
  }) async {
    final globalOverlayController =
        ref.read(globalOverlayControllerProvider.notifier);

    try {
      globalOverlayController.showLoading();
      final result = await operation();
      globalOverlayController.hideLoading();
      return result;
    } catch (error) {
      globalOverlayController.showError(
        title: errorTitle,
        message: error.toString(),
      );
      state = AsyncValue.error(error, StackTrace.current);
      return null;
    }
  }
}
