import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';
import 'drift_inventory_repository.dart';

/// Firestore-synced implementation of [InventoryRepository] for family sharing, wrapping [DriftInventoryRepository].
class FirestoreSyncedInventoryRepository implements InventoryRepository {
  FirestoreSyncedInventoryRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftInventoryRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftInventoryRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('inventory');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final data = doc.data();
          final item = InventoryItem.fromJson(data);
          await _driftRepo.saveItem(item);
        } catch (e, st) {
          AppLogger.error('FirestoreSyncedInventoryRepository read error', e, st);
        }
      }
    }, onError: (e, st) {
      AppLogger.error('FirestoreSyncedInventoryRepository snapshots error', e, st);
    });
  }

  @override
  Stream<List<InventoryItem>> watchItems() => _driftRepo.watchItems();

  @override
  Future<List<InventoryItem>> getItems() => _driftRepo.getItems();

  @override
  Future<void> saveItem(InventoryItem item) async {
    await _driftRepo.saveItem(item);
    try {
      await _remoteRef.doc(item.id).set(item.toJson());
      AppLogger.firebase('Inventory item synced to Firestore: ${item.id}');
    } catch (e, st) {
      AppLogger.error('FirestoreSyncedInventoryRepository save error', e, st);
    }
  }

  @override
  Future<void> deleteItem(String id) async {
    await _driftRepo.deleteItem(id);
    try {
      await _remoteRef.doc(id).delete();
      AppLogger.firebase('Inventory item deleted from Firestore: $id');
    } catch (e, st) {
      AppLogger.error('FirestoreSyncedInventoryRepository delete error', e, st);
    }
  }

  @override
  Future<void> adjustAmount(String id, double delta) async {
    await _driftRepo.adjustAmount(id, delta);
    final items = await getItems();
    final item = items.where((i) => i.id == id).firstOrNull;
    if (item != null) {
      try {
        await _remoteRef.doc(id).set(item.toJson());
      } catch (e, st) {
        AppLogger.error('FirestoreSyncedInventoryRepository adjustAmount error', e, st);
      }
    }
  }

  @override
  Future<void> addPurchasedItems(List<InventoryItem> items) async {
    await _driftRepo.addPurchasedItems(items);
    final all = await getItems();
    for (final item in items) {
      final match = all.where((i) => i.id == item.id).firstOrNull;
      if (match != null) {
        try {
          await _remoteRef.doc(match.id).set(match.toJson());
        } catch (e, st) {
          AppLogger.error('FirestoreSyncedInventoryRepository addPurchasedItems error', e, st);
        }
      }
    }
  }
}
