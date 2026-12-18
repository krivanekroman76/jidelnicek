import '../domain/auth_repository.dart';
import '../domain/user_profile_repository.dart';

class NoopUserProfileRepository implements UserProfileRepository {
  @override
  Future<void> syncUserProfile(AuthUser user) async {}
}
