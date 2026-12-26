import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'local_cache_service.dart';

/// Provides the singleton Drift [AppDatabase] instance for the application.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Provides the singleton [LocalCacheService] for offline-first persistent caching.
final localCacheServiceProvider = Provider<LocalCacheService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return LocalCacheService(db);
});
