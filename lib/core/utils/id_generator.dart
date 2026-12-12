import 'package:uuid/uuid.dart';

/// Generates unique string identifiers for domain entities.
abstract final class IdGenerator {
  static const Uuid _uuid = Uuid();

  /// Returns a new random UUID v4 string.
  static String nextId() => _uuid.v4();
}
