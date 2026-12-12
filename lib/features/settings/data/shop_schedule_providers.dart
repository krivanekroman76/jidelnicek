import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/shop_schedule.dart';
import '../domain/shop_schedule_repository.dart';
import 'drift_shop_schedule_repository.dart';

/// Provides the active [ShopScheduleRepository] implementation.
final shopScheduleRepositoryProvider = Provider<ShopScheduleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftShopScheduleRepository(db);
});

/// Streams the active shop closure schedule.
final shopScheduleStreamProvider = StreamProvider<ShopSchedule>((ref) {
  return ref.watch(shopScheduleRepositoryProvider).watchSchedule();
});

/// Provides current DateTime.now() to make time-based computations testable.
final nowProvider = Provider<DateTime>((ref) => DateTime.now());
