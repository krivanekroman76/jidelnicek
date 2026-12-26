import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/staple.dart';
import '../domain/staple_repository.dart';
import 'drift_staple_repository.dart';
import 'firestore_synced_staple_repository.dart';

/// Provides the active [StapleRepository] implementation.
final stapleRepositoryProvider = Provider<StapleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedStapleRepository(db, family.id);
  }
  return DriftStapleRepository(db);
});

/// Streams all staple supplies sorted by display name.
final staplesStreamProvider = StreamProvider<List<Staple>>((ref) {
  return ref.watch(stapleRepositoryProvider).watchStaples();
});
