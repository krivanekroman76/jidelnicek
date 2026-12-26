import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_profile_repository.dart';
import 'drift_perishable_profile_repository.dart';

/// Firestore-synced implementation of [PerishableProfileRepository] for family sharing.
class FirestoreSyncedPerishableProfileRepository implements PerishableProfileRepository {
  FirestoreSyncedPerishableProfileRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftPerishableProfileRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftPerishableProfileRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('perishable_profiles');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final profile = PerishableProfile.fromJson(doc.data());
          await _driftRepo.saveProfile(profile);
        } catch (e, st) {
          AppLogger.error('FirestoreSyncedPerishableProfileRepository read error', e, st);
        }
      }
    }, onError: (e, st) {
      AppLogger.error('FirestoreSyncedPerishableProfileRepository snapshots error', e, st);
    });
  }

  @override
  Stream<List<PerishableProfile>> watchProfiles() => _driftRepo.watchProfiles();

  @override
  Future<List<PerishableProfile>> getProfiles() => _driftRepo.getProfiles();

  @override
  Future<void> saveProfile(PerishableProfile profile) async {
    await _driftRepo.saveProfile(profile);
    try {
      await _remoteRef.doc(profile.normalizedName).set(profile.toJson());
      AppLogger.firebase('Perishable profile synced to Firestore: ${profile.normalizedName}');
    } catch (e, st) {
      AppLogger.error('FirestoreSyncedPerishableProfileRepository save error', e, st);
    }
  }

  @override
  Future<void> addProfiles(List<PerishableProfile> profiles) async {
    await _driftRepo.addProfiles(profiles);
    for (final p in profiles) {
      try {
        await _remoteRef.doc(p.normalizedName).set(p.toJson());
      } catch (e, st) {
        AppLogger.error('FirestoreSyncedPerishableProfileRepository addProfiles error', e, st);
      }
    }
  }

  @override
  Future<void> deleteProfile(String normalizedName) async {
    await _driftRepo.deleteProfile(normalizedName);
    try {
      await _remoteRef.doc(normalizedName).delete();
      AppLogger.firebase('Perishable profile deleted from Firestore: $normalizedName');
    } catch (e, st) {
      AppLogger.error('FirestoreSyncedPerishableProfileRepository delete error', e, st);
    }
  }
}
