import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_profile_repository.dart';
import 'drift_perishable_profile_repository.dart';

final perishableProfileRepositoryProvider =
    Provider<PerishableProfileRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftPerishableProfileRepository(db);
});

final perishableProfilesStreamProvider =
    StreamProvider<List<PerishableProfile>>((ref) {
  return ref.watch(perishableProfileRepositoryProvider).watchProfiles();
});
