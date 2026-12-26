import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/auth/data/desktop_oauth_strategy.dart';

void main() {
  group('Desktop OAuth & PKCE Tests', () {
    test('generateCodeChallenge matches RFC 7636 S256 test vector', () {
      // RFC 7636 Appendix B test vector
      const verifier = 'dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk';
      const expectedChallenge = 'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM';
      final challenge = generateCodeChallenge(verifier);
      expect(challenge, expectedChallenge);
    });

    test('buildAuthUrl constructs correct Google OAuth URL', () {
      const clientId = 'test_client_id.apps.googleusercontent.com';
      const redirectUri = 'http://127.0.0.1:8080';
      const state = 'test_state_123';
      const codeChallenge = 'test_challenge_abc';

      final url = buildAuthUrl(
        clientId: clientId,
        redirectUri: redirectUri,
        state: state,
        codeChallenge: codeChallenge,
      );

      expect(url, contains('accounts.google.com/o/oauth2/v2/auth'));
      expect(url, contains('client_id=$clientId'));
      expect(url, contains('redirect_uri=http%3A%2F%2F127.0.0.1%3A8080'));
      expect(url, contains('state=$state'));
      expect(url, contains('code_challenge=$codeChallenge'));
      expect(url, contains('code_challenge_method=S256'));
    });

    test('parseCallback extracts authorization code on valid state', () {
      final uri = Uri.parse('http://127.0.0.1:8080/?code=auth_code_xyz&state=my_secret_state');
      final code = parseCallback(uri, 'my_secret_state');
      expect(code, 'auth_code_xyz');
    });

    test('parseCallback throws on state mismatch', () {
      final uri = Uri.parse('http://127.0.0.1:8080/?code=auth_code_xyz&state=wrong_state');
      expect(() => parseCallback(uri, 'my_secret_state'), throwsException);
    });

    test('parseCallback throws on OAuth error parameter', () {
      final uri = Uri.parse('http://127.0.0.1:8080/?error=access_denied&state=my_secret_state');
      expect(() => parseCallback(uri, 'my_secret_state'), throwsException);
    });

    test('parseCallback throws on missing authorization code', () {
      final uri = Uri.parse('http://127.0.0.1:8080/?state=my_secret_state');
      expect(() => parseCallback(uri, 'my_secret_state'), throwsException);
    });
  });
}
