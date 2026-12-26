import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/utils/app_logger.dart';

void main() {
  test('AppLogger initializes and logs formatted entries with tags', () async {
    await AppLogger.init();

    AppLogger.userAction('Test user clicked button');
    AppLogger.autoAction('Test background sync completed');
    AppLogger.firebase('Test Firestore query executed');
    AppLogger.warning('Test warning');
    AppLogger.error('Test error', Exception('Sample error'));

    final logFile = File('logs/app_debug.log');
    expect(logFile.existsSync(), isTrue);

    final content = await logFile.readAsString();
    expect(content, contains('[USER_ACTION] Test user clicked button'));
    expect(content, contains('[AUTO_ACTION] Test background sync completed'));
    expect(content, contains('[NETWORK_FIREBASE] Test Firestore query executed'));
    expect(content, contains('[WARN] Test warning'));
    expect(content, contains('[ERROR] Test error'));
  });
}
