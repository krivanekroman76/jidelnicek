import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/database/local_cache_service.dart';
import '../../auth/domain/auth_repository.dart';
import '../../auth/domain/user_profile.dart';
import '../domain/family.dart';
import '../domain/family_repository.dart';
import '../domain/invite_code_utils.dart';

/// Firestore implementation of [FamilyRepository] with local persistent caching.
class FirestoreFamilyRepository implements FamilyRepository {
  FirestoreFamilyRepository({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
    LocalCacheService? cacheService,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance,
        _cacheService = cacheService;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final LocalCacheService? _cacheService;

  String? get _uid => _auth.currentUser?.uid;

  @override
  Stream<Family?> watchMyFamily() {
    return Stream.multi((controller) async {
      final cached = await _cacheService?.getCachedFamily();
      if (cached != null) {
        controller.add(cached);
      }

      final uid = _uid;
      if (uid == null) {
        controller.add(null);
        return;
      }

      final sub = _firestore
          .collection('users')
          .doc(uid)
          .snapshots()
          .asyncMap((userDoc) async {
        if (!userDoc.exists) {
          await _cacheService?.saveCachedFamily(null);
          return null;
        }

        final familyId = userDoc.data()?['familyId'] as String?;
        if (familyId == null) {
          await _cacheService?.saveCachedFamily(null);
          return null;
        }

        final familyDoc =
            await _firestore.collection('families').doc(familyId).get();
        if (!familyDoc.exists) {
          await _firestore.collection('users').doc(uid).update({
            'familyId': FieldValue.delete(),
          }).catchError((_) {});
          await _cacheService?.saveCachedFamily(null);
          await _cacheService?.saveCachedMembers(const []);
          return null;
        }

        final memberDoc = await _firestore
            .collection('families')
            .doc(familyId)
            .collection('members')
            .doc(uid)
            .get();

        if (!memberDoc.exists) {
          // User was removed by owner or left; clear familyId in profile
          await _firestore.collection('users').doc(uid).update({
            'familyId': FieldValue.delete(),
          }).catchError((_) {});
          await _cacheService?.saveCachedFamily(null);
          await _cacheService?.saveCachedMembers(const []);
          return null;
        }

        final data = familyDoc.data()!;
        final family = Family(
          id: familyDoc.id,
          name: data['name'] as String? ?? '',
          ownerUid: data['ownerUid'] as String? ?? '',
          createdAt:
              (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
        );

        await _cacheService?.saveCachedFamily(family);
        return family;
      }).listen(
        (family) {
          controller.add(family);
        },
        onError: (e) {
          controller.add(null);
        },
      );

      controller.onCancel = () {
        sub.cancel();
      };
    });
  }

  @override
  Stream<FamilyInvite?> watchActiveInvite() {
    return Stream.multi((controller) async {
      final uid = _uid;
      if (uid == null) {
        controller.add(null);
        return;
      }

      final userDoc = await _firestore.collection('users').doc(uid).get();
      final familyId = userDoc.data()?['familyId'] as String?;
      if (familyId == null) {
        controller.add(null);
        return;
      }

      // Watch family document directly where inviteCode and inviteExpiresAt are stored
      final sub = _firestore
          .collection('families')
          .doc(familyId)
          .snapshots()
          .map((familyDoc) {
        if (!familyDoc.exists) return null;
        final data = familyDoc.data()!;
        final code = data['inviteCode'] as String?;
        final expiresAtTimestamp = data['inviteExpiresAt'] as Timestamp?;
        if (code == null || expiresAtTimestamp == null) return null;

        final expiresAt = expiresAtTimestamp.toDate();
        final now = DateTime.now();
        if (!InviteCodeUtils.isExpired(expiresAt, now: now)) {
          return FamilyInvite(
            code: code,
            familyId: familyId,
            createdBy: data['ownerUid'] as String? ?? '',
            expiresAt: expiresAt,
          );
        }
        return null;
      }).listen(
        (invite) => controller.add(invite),
        onError: (_) => controller.add(null),
      );

      controller.onCancel = () {
        sub.cancel();
      };
    });
  }

  @override
  Future<String> createFamily(String name) async {
    final uid = _uid;
    if (uid == null) throw Exception('Uživatel není přihlášen.');

    final familyRef = _firestore.collection('families').doc();
    final familyId = familyRef.id;
    final memberRef = familyRef.collection('members').doc(uid);
    final userRef = _firestore.collection('users').doc(uid);

    final now = FieldValue.serverTimestamp();
    final currentUser = _auth.currentUser;

    final batch = _firestore.batch();
    batch.set(familyRef, {
      'name': name.trim(),
      'ownerUid': uid,
      'createdAt': now,
    });
    batch.set(memberRef, {
      'role': FamilyRole.owner.toJson(),
      'displayName': currentUser?.displayName ?? currentUser?.email?.split('@').first,
      'photoUrl': currentUser?.photoURL,
      'joinedAt': now,
    });
    batch.set(
      userRef,
      buildUserProfileMap(
        AuthUser(
          uid: uid,
          displayName: currentUser?.displayName ?? currentUser?.email?.split('@').first,
          photoUrl: currentUser?.photoURL,
        ),
        isNewUser: false,
        familyId: familyId,
      ),
      SetOptions(merge: true),
    );

    await batch.commit();

    final family = Family(
      id: familyId,
      name: name.trim(),
      ownerUid: uid,
      createdAt: DateTime.now(),
    );
    await _cacheService?.saveCachedFamily(family);

    return familyId;
  }

  @override
  Stream<List<FamilyMember>> watchMembers() {
    return Stream.multi((controller) async {
      final cachedMembers = await _cacheService?.getCachedMembers();
      if (cachedMembers != null && cachedMembers.isNotEmpty) {
        controller.add(cachedMembers);
      }

      final uid = _uid;
      if (uid == null) {
        controller.add(const []);
        return;
      }

      final sub = _firestore
          .collection('users')
          .doc(uid)
          .snapshots()
          .asyncMap((userDoc) async {
        if (!userDoc.exists) {
          await _cacheService?.saveCachedMembers(const []);
          return const <FamilyMember>[];
        }

        final familyId = userDoc.data()?['familyId'] as String?;
        if (familyId == null) {
          await _cacheService?.saveCachedMembers(const []);
          return const <FamilyMember>[];
        }

        final membersSnap = await _firestore
            .collection('families')
            .doc(familyId)
            .collection('members')
            .get();

        final members = membersSnap.docs.map((doc) {
          final data = doc.data();
          return FamilyMember(
            uid: doc.id,
            role: FamilyRole.fromJson(data['role'] as String?),
            displayName: data['displayName'] as String?,
            photoUrl: data['photoUrl'] as String?,
            joinedAt:
                (data['joinedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
          );
        }).toList();

        await _cacheService?.saveCachedMembers(members);
        return members;
      }).listen(
        (members) {
          controller.add(members);
        },
        onError: (e) {
          controller.add(const []);
        },
      );

      controller.onCancel = () {
        sub.cancel();
      };
    });
  }

  @override
  Future<String> createInvite() async {
    final uid = _uid;
    if (uid == null) throw Exception('Uživatel není přihlášen.');

    final userDoc = await _firestore.collection('users').doc(uid).get();
    final familyId = userDoc.data()?['familyId'] as String?;
    if (familyId == null) throw Exception('Nejste členem žádné rodiny.');

    final familyDoc = await _firestore.collection('families').doc(familyId).get();
    if (!familyDoc.exists || familyDoc.data()?['ownerUid'] != uid) {
      throw Exception('Pouze vlastník rodiny může vytvářet pozvánky.');
    }

    // Clear any previous invite document if exists
    final oldCode = familyDoc.data()?['inviteCode'] as String?;
    if (oldCode != null) {
      await _firestore.collection('invites').doc(oldCode).delete().catchError((_) {});
    }

    final code = InviteCodeUtils.generateCode();
    final expiresAt = DateTime.now().add(const Duration(days: 7));

    final batch = _firestore.batch();
    final inviteRef = _firestore.collection('invites').doc(code);
    final familyRef = _firestore.collection('families').doc(familyId);

    batch.set(inviteRef, {
      'familyId': familyId,
      'createdBy': uid,
      'expiresAt': Timestamp.fromDate(expiresAt),
    });
    batch.update(familyRef, {
      'inviteCode': code,
      'inviteExpiresAt': Timestamp.fromDate(expiresAt),
    });

    await batch.commit();
    return code;
  }

  @override
  Future<void> revokeInvite() async {
    final uid = _uid;
    if (uid == null) return;

    final userDoc = await _firestore.collection('users').doc(uid).get();
    final familyId = userDoc.data()?['familyId'] as String?;
    if (familyId == null) return;

    final familyDoc = await _firestore.collection('families').doc(familyId).get();
    final code = familyDoc.data()?['inviteCode'] as String?;

    final batch = _firestore.batch();
    if (code != null) {
      batch.delete(_firestore.collection('invites').doc(code));
    }
    batch.update(_firestore.collection('families').doc(familyId), {
      'inviteCode': FieldValue.delete(),
      'inviteExpiresAt': FieldValue.delete(),
    });

    await batch.commit();
  }

  @override
  Future<void> joinFamily(String code) async {
    final uid = _uid;
    if (uid == null) throw Exception('Uživatel není přihlášen.');

    final normalized = InviteCodeUtils.normalizeCode(code);
    DocumentSnapshot<Map<String, dynamic>> inviteDoc;
    try {
      inviteDoc = await _firestore.collection('invites').doc(normalized).get();
    } catch (e) {
      if (e is FirebaseException && e.code == 'permission-denied') {
        throw Exception('Neplatný nebo neexistující kód pozvánky.');
      }
      rethrow;
    }

    if (!inviteDoc.exists) {
      throw Exception('Neplatný nebo neexistující kód pozvánky.');
    }

    final inviteData = inviteDoc.data()!;
    final familyId = inviteData['familyId'] as String?;
    final expiresAtTimestamp = inviteData['expiresAt'] as Timestamp?;

    if (familyId == null || expiresAtTimestamp == null || InviteCodeUtils.isExpired(expiresAtTimestamp.toDate(), now: DateTime.now())) {
      throw Exception('Platnost kódu pozvánky vypršela.');
    }

    final memberRef = _firestore
        .collection('families')
        .doc(familyId)
        .collection('members')
        .doc(uid);
    final userRef = _firestore.collection('users').doc(uid);
    final currentUser = _auth.currentUser;

    final batch = _firestore.batch();
    batch.set(memberRef, {
      'role': FamilyRole.member.toJson(),
      'displayName': currentUser?.displayName ?? currentUser?.email?.split('@').first,
      'photoUrl': currentUser?.photoURL,
      'joinedAt': FieldValue.serverTimestamp(),
      'inviteCode': normalized,
    });
    batch.set(
      userRef,
      buildUserProfileMap(
        AuthUser(
          uid: uid,
          displayName: currentUser?.displayName ?? currentUser?.email?.split('@').first,
          photoUrl: currentUser?.photoURL,
        ),
        isNewUser: false,
        familyId: familyId,
      ),
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  @override
  Future<void> leaveFamily() async {
    final uid = _uid;
    if (uid == null) return;

    final userDoc = await _firestore.collection('users').doc(uid).get();
    final familyId = userDoc.data()?['familyId'] as String?;
    if (familyId == null) return;

    final familyDoc = await _firestore.collection('families').doc(familyId).get();
    if (familyDoc.exists && familyDoc.data()?['ownerUid'] == uid) {
      throw Exception('Vlastník nemůže opustit rodinu bez jejího smazání nebo převodu vlastnictví.');
    }

    final memberRef = _firestore
        .collection('families')
        .doc(familyId)
        .collection('members')
        .doc(uid);
    final userRef = _firestore.collection('users').doc(uid);
    final currentUser = _auth.currentUser;

    final batch = _firestore.batch();
    batch.delete(memberRef);
    batch.set(
      userRef,
      buildUserProfileMap(
        AuthUser(
          uid: uid,
          displayName: currentUser?.displayName ?? currentUser?.email?.split('@').first,
          photoUrl: currentUser?.photoURL,
        ),
        isNewUser: false,
        clearFamilyId: true,
      ),
      SetOptions(merge: true),
    );

    await batch.commit();
    await _cacheService?.saveCachedFamily(null);
    await _cacheService?.saveCachedMembers(const []);
  }

  @override
  Future<void> removeMember(String targetUid) async {
    final uid = _uid;
    if (uid == null) return;

    final userDoc = await _firestore.collection('users').doc(uid).get();
    final familyId = userDoc.data()?['familyId'] as String?;
    if (familyId == null) return;

    final familyDoc =
        await _firestore.collection('families').doc(familyId).get();
    if (familyDoc.data()?['ownerUid'] != uid) {
      throw Exception('Pouze vlastník rodiny může odebrat členy.');
    }

    if (targetUid == uid) {
      throw Exception(
          'Vlastník nemůže odebrat sám sebe (použijte opuštění nebo smazání rodiny).');
    }

    final memberRef = _firestore
        .collection('families')
        .doc(familyId)
        .collection('members')
        .doc(targetUid);
    final targetUserRef = _firestore.collection('users').doc(targetUid);

    final batch = _firestore.batch();
    batch.delete(memberRef);
    batch.update(targetUserRef, {'familyId': FieldValue.delete()});

    await batch.commit();
  }

  @override
  Future<void> deleteFamily() async {
    final uid = _uid;
    if (uid == null) return;

    final userDoc = await _firestore.collection('users').doc(uid).get();
    final familyId = userDoc.data()?['familyId'] as String?;
    if (familyId == null) return;

    final familyRef = _firestore.collection('families').doc(familyId);
    final familyDoc = await familyRef.get();
    if (familyDoc.data()?['ownerUid'] != uid) {
      throw Exception('Pouze vlastník rodiny může smazat rodinu.');
    }

    final membersSnap = await familyRef.collection('members').get();
    final batchMembers = _firestore.batch();
    for (final doc in membersSnap.docs) {
      batchMembers.delete(doc.reference);
    }
    await batchMembers.commit();

    await familyRef.delete();
    await _cacheService?.saveCachedFamily(null);
    await _cacheService?.saveCachedMembers(const []);
  }
}
