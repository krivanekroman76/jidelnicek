import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_profile_repository.dart';
import 'drift_perishable_profile_repository.dart';
import 'firestore_synced_perishable_profile_repository.dart';

final perishableProfileRepositoryProvider =
    Provider<PerishableProfileRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedPerishableProfileRepository(db, family.id);
  }
  return DriftPerishableProfileRepository(db);
});

final perishableProfilesStreamProvider =
    StreamProvider<List<PerishableProfile>>((ref) {
  return ref.watch(perishableProfileRepositoryProvider).watchProfiles();
});
