import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/settings_repository.dart';
import 'drift_settings_repository.dart';

/// Provides the active [SettingsRepository] implementation.
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftSettingsRepository(db);
});

/// Streams the inventory deduction mode setting.
final inventoryDeductionModeStreamProvider =
    StreamProvider<InventoryDeductionMode>((ref) {
  return ref.watch(settingsRepositoryProvider).watchDeductionMode();
});
