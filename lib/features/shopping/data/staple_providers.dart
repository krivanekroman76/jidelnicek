import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/staple.dart';
import '../domain/staple_repository.dart';
import 'drift_staple_repository.dart';

/// Provides the active [StapleRepository] implementation.
final stapleRepositoryProvider = Provider<StapleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftStapleRepository(db);
});

/// Streams all staple supplies sorted by display name.
final staplesStreamProvider = StreamProvider<List<Staple>>((ref) {
  return ref.watch(stapleRepositoryProvider).watchStaples();
});
