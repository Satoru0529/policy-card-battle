import 'package:logger/logger.dart' as l;

final _logger = l.Logger(
  printer: l.PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 50,
    colors: true,
    printEmojis: true,
  ),
);

class Logger {
  const Logger._();

  static void debug(dynamic message) {
    _logger.d(message);
  }

  static void info(
    dynamic message, {
    Object? error,
  }) {
    _logger.i(message, error: error);
  }

  static void warning(dynamic message) {
    _logger.w(message);
  }

  static void error(
    dynamic message, {
    Object? error,
  }) {
    _logger.e(message, error: error);
  }
}
