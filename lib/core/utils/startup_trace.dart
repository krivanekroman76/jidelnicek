import 'app_logger.dart';

/// Performance and timing trace for application startup phases.
class StartupTrace {
  StartupTrace._();
  static final StartupTrace instance = StartupTrace._();

  final Stopwatch _stopwatch = Stopwatch();
  int? timeToFirstFrameMs;
  int? firebaseReadyMs;
  int? firstAuthEventMs;
  int? firstFamilySnapshotMs;

  void start() {
    if (!_stopwatch.isRunning) {
      _stopwatch.start();
    }
  }

  void markFirstFrame() {
    if (timeToFirstFrameMs == null) {
      timeToFirstFrameMs = _stopwatch.elapsedMilliseconds;
      AppLogger.info('StartupTrace: Time to first frame: ${timeToFirstFrameMs}ms');
    }
  }

  void markFirebaseReady() {
    if (firebaseReadyMs == null) {
      firebaseReadyMs = _stopwatch.elapsedMilliseconds;
      AppLogger.info('StartupTrace: Firebase ready: ${firebaseReadyMs}ms');
    }
  }

  void markFirstAuthEvent() {
    if (firstAuthEventMs == null) {
      firstAuthEventMs = _stopwatch.elapsedMilliseconds;
      AppLogger.info('StartupTrace: First auth event: ${firstAuthEventMs}ms');
    }
  }

  void markFirstFamilySnapshot() {
    if (firstFamilySnapshotMs == null) {
      firstFamilySnapshotMs = _stopwatch.elapsedMilliseconds;
      AppLogger.info('StartupTrace: First family snapshot: ${firstFamilySnapshotMs}ms');
    }
  }
}
