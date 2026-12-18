import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Indicates whether Firebase initialized successfully and is available.
final firebaseAvailableProvider = Provider<bool>((ref) {
  return false;
});
