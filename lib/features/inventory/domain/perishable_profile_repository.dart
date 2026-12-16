import 'perishable_profile.dart';

abstract interface class PerishableProfileRepository {
  Stream<List<PerishableProfile>> watchProfiles();
  Future<List<PerishableProfile>> getProfiles();
  Future<void> saveProfile(PerishableProfile profile);
  Future<void> addProfiles(List<PerishableProfile> profiles);
  Future<void> deleteProfile(String normalizedName);
}
