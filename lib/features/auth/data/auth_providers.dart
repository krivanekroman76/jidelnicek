import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../domain/auth_repository.dart';
import 'firebase_auth_repository.dart';
import 'noop_auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final isAvailable = ref.watch(firebaseAvailableProvider);
  if (!isAvailable) {
    return NoopAuthRepository();
  }
  final cacheService = ref.watch(localCacheServiceProvider);
  return FirebaseAuthRepository(cacheService: cacheService);
});

final authStateStreamProvider = StreamProvider<AuthUser?>((ref) {
  return ref.watch(authRepositoryProvider).watchAuthState();
});
