import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/auth/domain/auth_repository.dart';

void main() {
  test('AuthUser model equality and property validation', () {
    const user1 = AuthUser(
      uid: 'user_123',
      displayName: 'Jan Novák',
      photoUrl: 'https://example.com/avatar.png',
    );

    const user2 = AuthUser(
      uid: 'user_123',
      displayName: 'Jan Novák',
      photoUrl: 'https://example.com/avatar.png',
    );

    expect(user1, user2);
    expect(user1.uid, 'user_123');
    expect(user1.displayName, 'Jan Novák');
  });
}
