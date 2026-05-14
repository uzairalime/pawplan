import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class Log {
  static final Logger _logger = Logger(
    filter: ProductionFilter(),
    printer: PrettyPrinter(
      colors: true,
      printEmojis: false,
      methodCount: 0,
      errorMethodCount: 0,
      levelColors: {
        Level.trace: const AnsiColor.fg(250), // White
        Level.debug: const AnsiColor.fg(13), // Magenta
        Level.info: const AnsiColor.fg(14), // Cyan
        Level.warning: const AnsiColor.fg(11), // Yellow
        Level.error: const AnsiColor.fg(9), // Red
        Level.fatal: const AnsiColor.fg(196), // Bright Red
      },
    ),
  );

  static void info(String message) {
    if (kDebugMode) {
      _logger.i('[INFO] $message');
    }
  }

  static void debug(String message) {
    if (kDebugMode) {
      _logger.d('[DEBUG] $message');
    }
  }

  static void warning(String message) {
    if (kDebugMode) {
      _logger.w('[WARNING] $message');
    }
  }

  static void error(
    String message, [
    Object? error,
    StackTrace? stackTrace,
    DateTime? time,
  ]) {
    _logger.e(message, error: error, stackTrace: stackTrace, time: time);
  }



  static void verbose(String message) {
    if (kDebugMode) {
      _logger.t('[TRACE] $message');
    }
  }
}

/// Custom filter to only log in debug mode
class ProductionFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return kDebugMode;
  }
}
