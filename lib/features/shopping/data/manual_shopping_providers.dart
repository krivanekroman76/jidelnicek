import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/manual_shopping_repository.dart';
import 'drift_manual_shopping_repository.dart';
import '../domain/manual_shopping_item.dart';

final manualShoppingRepositoryProvider =
    Provider<ManualShoppingRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftManualShoppingRepository(db);
});

final manualShoppingStreamProvider =
    StreamProvider<List<ManualShoppingItem>>((ref) {
  return ref.watch(manualShoppingRepositoryProvider).watchItems();
});
