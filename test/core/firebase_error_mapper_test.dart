import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jidelnicek/core/firebase/firebase_error_mapper.dart';

void main() {
  group('FirebaseErrorMapper', () {
    test('maps FirebaseAuthException codes correctly', () {
      final authEx = FirebaseAuthException(code: 'invalid-credential', message: 'Invalid');
      final msg = FirebaseErrorMapper.mapError(authEx);
      expect(msg, contains('Neplatné přihlašovací údaje'));
    });

    test('maps FirebaseException codes correctly', () {
      final firestoreEx = FirebaseException(plugin: 'cloud_firestore', code: 'permission-denied', message: 'Denied');
      final msg = FirebaseErrorMapper.mapError(firestoreEx);
      expect(msg, contains('Nedostatečná oprávnění'));
    });

    test('handles unknown errors gracefully', () {
      final msg = FirebaseErrorMapper.mapError('some generic error');
      expect(msg, contains('Došlo k neočekávané chybě'));
    });
  });
}
