import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/inventory_lot.dart';
import '../domain/inventory_lot_repository.dart';
import 'drift_inventory_lot_repository.dart';

/// Firestore-synced implementation of [InventoryLotRepository] for family sharing, wrapping [DriftInventoryLotRepository].
class FirestoreSyncedInventoryLotRepository implements InventoryLotRepository {
  FirestoreSyncedInventoryLotRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftInventoryLotRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftInventoryLotRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('inventory_lots');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final data = doc.data();
          final lot = InventoryLot.fromJson(data);
          await _driftRepo.saveLot(lot);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<InventoryLot>> watchLots() => _driftRepo.watchLots();

  @override
  Future<List<InventoryLot>> getLots() => _driftRepo.getLots();

  @override
  Future<void> saveLot(InventoryLot lot) async {
    await _driftRepo.saveLot(lot);
    try {
      await _remoteRef.doc(lot.id).set(lot.toJson());
    } catch (_) {}
  }

  @override
  Future<void> addLots(List<InventoryLot> lots) async {
    await _driftRepo.addLots(lots);
    for (final lot in lots) {
      try {
        await _remoteRef.doc(lot.id).set(lot.toJson());
      } catch (_) {}
    }
  }

  @override
  Future<void> deleteLot(String id) async {
    await _driftRepo.deleteLot(id);
    try {
      await _remoteRef.doc(id).delete();
    } catch (_) {}
  }

  @override
  Future<void> adjustAmount(String id, double delta) async {
    await _driftRepo.adjustAmount(id, delta);
    final lots = await getLots();
    final lot = lots.where((l) => l.id == id).firstOrNull;
    if (lot != null) {
      try {
        await _remoteRef.doc(id).set(lot.toJson());
      } catch (_) {}
    } else {
      try {
        await _remoteRef.doc(id).delete();
      } catch (_) {}
    }
  }
}
