import 'auth_repository.dart';

abstract interface class UserProfileRepository {
  Future<void> syncUserProfile(AuthUser user);
}
