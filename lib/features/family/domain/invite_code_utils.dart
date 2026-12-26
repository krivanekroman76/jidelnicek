import 'dart:math';

/// Utility functions for generating, normalizing, and formatting family invite codes.
abstract final class InviteCodeUtils {
  // Alphabet without ambiguous characters (no I, O, 0, 1)
  static const String _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Generates a secure random 10-character code.
  static String generateCode() {
    final random = Random.secure();
    final chars = List.generate(
      10,
      (_) => _alphabet[random.nextInt(_alphabet.length)],
    );
    return chars.join();
  }

  /// Formats a raw 10-character code into `XXXXX-XXXXX`.
  static String formatCode(String rawCode) {
    final cleaned = normalizeCode(rawCode);
    if (cleaned.length != 10) return rawCode;
    return '${cleaned.substring(0, 5)}-${cleaned.substring(5, 10)}';
  }

  /// Normalizes input code: trims, removes spaces and dashes, converts to uppercase.
  static String normalizeCode(String input) {
    return input.replaceAll(RegExp(r'[\s-]'), '').toUpperCase().trim();
  }

  /// Checks whether an invite code is expired against [now].
  static bool isExpired(DateTime expiresAt, {required DateTime now}) {
    return now.isAfter(expiresAt);
  }
}
