import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension AsyncValueWidget<T> on AsyncValue<T> {
  Widget whenWidget({
    required Widget Function(T data) data,
    Widget? loading,
    Widget Function(Object, StackTrace?)? error,
    double? loadingAndErrorHeight,
    bool showProgressIndicator = true,
  }) {
    return when(
      loading: () => SizedBox(
        height: loadingAndErrorHeight,
        child: loading ??
            (showProgressIndicator
                ? const Center(child: CircularProgressIndicator())
                : const SizedBox.shrink()),
      ),
      error: error ??
          (e, s) => SizedBox(
                height: loadingAndErrorHeight,
                child: _errorWidget(e, s),
              ),
      data: data,
    );
  }

  Widget _errorWidget(Object e, StackTrace? s) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 48),
          const Gap(16),
          Text(
            e.toString(),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        ],
      ),
    );
  }
}
