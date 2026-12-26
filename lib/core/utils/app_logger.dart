import 'dart:developer' as developer;
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

/// Centralized logging utility with structured tags (`[USER_ACTION]`, `[AUTO_ACTION]`, `[NETWORK_FIREBASE]`, `[ERROR]`).
///
/// Activated via `--dart-define=DEBUG_LOGS=true` or automatically in debug mode.
/// Writes timestamped log entries to `logs/app_debug.log` on Desktop/Mobile, and console on Web.
abstract final class AppLogger {
  static const bool _enabled =
      bool.fromEnvironment('DEBUG_LOGS', defaultValue: kDebugMode);
  static File? _logFile;
  static bool _initialized = false;

  /// Initializes the logger and creates `logs/app_debug.log` if enabled and supported.
  static Future<void> init() async {
    if (!_enabled || _initialized || kIsWeb) return;
    try {
      final logsDir = Directory('logs');
      if (!logsDir.existsSync()) {
        logsDir.createSync(recursive: true);
      }
      _logFile = File('logs/app_debug.log');
      final header =
          '\n=================== APP SESSION STARTED ${DateTime.now().toIso8601String()} ===================\n';
      await _logFile?.writeAsString(header, mode: FileMode.append);
      _initialized = true;
    } catch (e) {
      debugPrint('AppLogger init failed: $e');
    }
  }

  /// Logs a user interaction (e.g. button click, input submission).
  static void userAction(String message) {
    _log('USER_ACTION', message);
  }

  /// Logs an automated background action (e.g. cache read, timer tick, stream update).
  static void autoAction(String message) {
    _log('AUTO_ACTION', message);
  }

  /// Logs a Firebase Auth or Firestore network event.
  static void firebase(String message) {
    _log('NETWORK_FIREBASE', message);
  }

  /// Logs general informational messages.
  static void info(String message) {
    _log('INFO', message);
  }

  /// Logs a warning message.
  static void warning(String message) {
    _log('WARN', message);
  }

  /// Logs an error with optional error details and stack trace.
  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    final details = error != null ? ' | Details: $error' : '';
    _log('ERROR', '$message$details');
  }

  static void _log(String tag, String message) {
    if (!_enabled) return;
    final timestamp =
        DateFormat('yyyy-MM-dd HH:mm:ss.SSS').format(DateTime.now());
    final line = '[$timestamp] [$tag] $message\n';

    debugPrint(line.trim());
    developer.log(message, name: tag);

    if (_logFile != null && !kIsWeb) {
      try {
        _logFile!.writeAsStringSync(line, mode: FileMode.append);
      } catch (_) {}
    }
  }
}
