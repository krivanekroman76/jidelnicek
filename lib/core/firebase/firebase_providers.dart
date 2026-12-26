import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Firebase initialization status state.
enum FirebaseInitStatus { initializing, ready, failed }

/// Notifier holding current Firebase initialization status.
class FirebaseInitNotifier extends Notifier<FirebaseInitStatus> {
  @override
  FirebaseInitStatus build() => FirebaseInitStatus.ready;

  void setStatus(FirebaseInitStatus status) {
    state = status;
  }
}

/// Provider holding current Firebase initialization status.
final firebaseInitStatusProvider =
    NotifierProvider<FirebaseInitNotifier, FirebaseInitStatus>(
  FirebaseInitNotifier.new,
);

/// Indicates whether Firebase initialized successfully and is available.
final firebaseAvailableProvider = Provider<bool>((ref) {
  return ref.watch(firebaseInitStatusProvider) == FirebaseInitStatus.ready;
});
