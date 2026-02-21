import 'package:flutter/foundation.dart';

@immutable
sealed class Result<T, E extends Exception> {
  const Result();

  bool get isSuccess => this is Success<T, E>;
  bool get isFailure => this is Failure<T, E>;

  T? get valueOrNull => switch (this) {
    Success(value: final value) => value,
    Failure() => null,
  };

  E? get exceptionOrNull => switch (this) {
    Success() => null,
    Failure(exception: final exception) => exception,
  };

  Result<R, E> map<R>(R Function(T value) transform) {
    return switch (this) {
      Success(value: final value) => Success(transform(value)),
      Failure(exception: final exception, stackTrace: final stackTrace) =>
        Failure(exception, stackTrace),
    };
  }

  Result<R, E> flatMap<R>(Result<R, E> Function(T value) transform) {
    return switch (this) {
      Success(value: final value) => transform(value),
      Failure(exception: final exception, stackTrace: final stackTrace) =>
        Failure(exception, stackTrace),
    };
  }

  T unwrap() {
    return switch (this) {
      Success(value: final value) => value,
      Failure(exception: final exception) => throw exception,
    };
  }

  T unwrapOr(T defaultValue) {
    return switch (this) {
      Success(value: final value) => value,
      Failure() => defaultValue,
    };
  }
}

@immutable
final class Success<T, E extends Exception> extends Result<T, E> {
  const Success(this.value);
  final T value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Success<T, E> && value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Success($value)';
}

@immutable
final class Failure<T, E extends Exception> extends Result<T, E> {
  const Failure(this.exception, this.stackTrace);
  final E exception;
  final StackTrace stackTrace;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure<T, E> &&
          exception == other.exception &&
          stackTrace == other.stackTrace;

  @override
  int get hashCode => Object.hash(exception, stackTrace);

  @override
  String toString() => 'Failure($exception)';
}
