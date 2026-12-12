import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/generator_settings.dart';
import '../domain/generator_settings_repository.dart';
import 'drift_generator_settings_repository.dart';

/// Provides the active [GeneratorSettingsRepository] implementation.
final generatorSettingsRepositoryProvider =
    Provider<GeneratorSettingsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftGeneratorSettingsRepository(db);
});

/// Streams active generator settings.
final generatorSettingsStreamProvider =
    StreamProvider<GeneratorSettings>((ref) {
  return ref.watch(generatorSettingsRepositoryProvider).watchSettings();
});
