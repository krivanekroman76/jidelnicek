import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/firebase/firebase_providers.dart';
import '../domain/user_profile_repository.dart';
import 'firestore_user_profile_repository.dart';
import 'noop_user_profile_repository.dart';

final userProfileRepositoryProvider = Provider<UserProfileRepository>((ref) {
  final isAvailable = ref.watch(firebaseAvailableProvider);
  if (!isAvailable) {
    return NoopUserProfileRepository();
  }
  return FirestoreUserProfileRepository();
});
