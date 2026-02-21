import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'global_overlay_controller.freezed.dart';
part 'global_overlay_controller.g.dart';

@freezed
abstract class OverlayState with _$OverlayState {
  const factory OverlayState({
    @Default(false) bool isLoading,
    String? errorTitle,
    String? errorMessage,
  }) = _OverlayState;

  const OverlayState._();

  bool get hasError => errorTitle != null && errorMessage != null;
}

@riverpod
class GlobalOverlayController extends _$GlobalOverlayController {
  @override
  OverlayState build() {
    return const OverlayState();
  }

  void showLoading() {
    state = state.copyWith(isLoading: true);
  }

  void hideLoading() {
    state = state.copyWith(isLoading: false);
  }

  void showError({required String title, required String message}) {
    state = state.copyWith(
      isLoading: false,
      errorTitle: title,
      errorMessage: message,
    );
  }

  void hideError() {
    state = state.copyWith(errorTitle: null, errorMessage: null);
  }

  void hide() {
    state = const OverlayState();
  }
}
