import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../../../core/utils/app_logger.dart';
import 'google_sign_in_strategy.dart';

/// Pure PKCE helper: generates random string verifier.
String generateRandomString(int length, {Random? random}) {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
  final rnd = random ?? Random.secure();
  return List.generate(length, (_) => chars[rnd.nextInt(chars.length)]).join();
}

/// Pure PKCE helper: generates S256 code challenge from code verifier (RFC 7636).
String generateCodeChallenge(String codeVerifier) {
  final bytes = utf8.encode(codeVerifier);
  final digest = sha256.convert(bytes);
  return base64UrlEncode(digest.bytes).replaceAll('=', '');
}

/// Pure helper: builds Google OAuth authorization URL.
String buildAuthUrl({
  required String clientId,
  required String redirectUri,
  required String state,
  required String codeChallenge,
}) {
  final uri = Uri.https('accounts.google.com', '/o/oauth2/v2/auth', {
    'client_id': clientId,
    'redirect_uri': redirectUri,
    'response_type': 'code',
    'scope': 'openid email profile',
    'state': state,
    'code_challenge': codeChallenge,
    'code_challenge_method': 'S256',
  });
  return uri.toString();
}

/// Pure helper: parses OAuth callback redirect URI and validates state.
String parseCallback(Uri uri, String expectedState) {
  final error = uri.queryParameters['error'];
  if (error != null) {
    throw Exception('OAuth error from provider: $error');
  }

  final state = uri.queryParameters['state'];
  if (state == null || state != expectedState) {
    throw Exception('OAuth state mismatch error.');
  }

  final code = uri.queryParameters['code'];
  if (code == null || code.isEmpty) {
    throw Exception('OAuth authorization code missing from redirect.');
  }

  return code;
}

/// Desktop / standalone OAuth 2.0 loopback flow with PKCE for Windows, macOS, and Linux.
class DesktopOAuthStrategy implements GoogleSignInStrategy {
  DesktopOAuthStrategy({
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  @override
  Future<UserCredential?> signIn() async {
    const clientId = String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_ID');
    const clientSecret = String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_SECRET');

    if (clientId.isEmpty || clientSecret.isEmpty) {
      AppLogger.error('Desktop Google Sign-In missing dart-defines: GOOGLE_DESKTOP_CLIENT_ID or GOOGLE_DESKTOP_CLIENT_SECRET');
      throw Exception(
        'Chybí konfigurace pro přihlášení přes Google na desktopu. '
        'Ujistěte se, že při spuštění předáte parametry --dart-define=GOOGLE_DESKTOP_CLIENT_ID=... a --dart-define=GOOGLE_DESKTOP_CLIENT_SECRET=...',
      );
    }

    HttpServer? server;
    try {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      final port = server.port;
      final redirectUri = 'http://127.0.0.1:$port';

      final codeVerifier = generateRandomString(64);
      final codeChallenge = generateCodeChallenge(codeVerifier);
      final state = generateRandomString(32);

      final authUrl = buildAuthUrl(
        clientId: clientId,
        redirectUri: redirectUri,
        state: state,
        codeChallenge: codeChallenge,
      );

      AppLogger.userAction('Otevírání prohlížeče pro desktopové přihlášení přes Google');
      final launched = await launchUrl(Uri.parse(authUrl), mode: LaunchMode.externalApplication);
      if (!launched) {
        throw Exception('Nepodařilo se otevřít prohlížeč pro ověření.');
      }

      // Wait for redirect request with 3 minutes timeout
      HttpRequest request;
      try {
        request = await server.first.timeout(const Duration(minutes: 3));
      } on TimeoutException {
        AppLogger.warning('Desktop Google Sign-In vypršel časový limit (3 minuty)');
        return null;
      }

      final response = request.response;
      response.headers.contentType = ContentType.html;
      response.write('''
        <html lang="cs">
          <head><meta charset="utf-8"><title>Jídelníček - Přihlášení</title></head>
          <body style="font-family: sans-serif; text-align: center; padding-top: 50px;">
            <h2>Autentizace proběhla úspěšně!</h2>
            <p>Tento panel můžete nyní zavřít a vrátit se do aplikace Jídelníček.</p>
          </body>
        </html>
      ''');
      await response.close();

      final callbackUri = request.requestedUri;
      final code = parseCallback(callbackUri, state);

      AppLogger.firebase('Exchange authorization code for tokens with Google OAuth2 API');
      final tokenResponse = await _httpClient.post(
        Uri.parse('https://oauth2.googleapis.com/token'),
        body: {
          'client_id': clientId,
          'client_secret': clientSecret,
          'code': code,
          'code_verifier': codeVerifier,
          'grant_type': 'authorization_code',
          'redirect_uri': redirectUri,
        },
      );

      if (tokenResponse.statusCode != 200) {
        throw Exception('Selhala výměna tokenu s Google (HTTP ${tokenResponse.statusCode}): ${tokenResponse.body}');
      }

      final tokenData = jsonDecode(tokenResponse.body) as Map<String, dynamic>;
      final idToken = tokenData['id_token'] as String?;
      final accessToken = tokenData['access_token'] as String?;

      if (idToken == null) {
        throw Exception('Chybí id_token v odpovědi Google OAuth.');
      }

      AppLogger.firebase('Google OAuth tokens obtained successfully; signing in with credential');
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: accessToken,
      );

      return await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e, stack) {
      AppLogger.error('Desktop Google Sign-In selhal', e, stack);
      // Record evidence in docs/AUDIT_FAMILY_SYNC.md if signInWithCredential fails on desktop
      _recordAuditEvidence(e.toString());
      rethrow;
    } finally {
      await server?.close(force: true);
    }
  }

  void _recordAuditEvidence(String errorText) {
    try {
      final file = File('docs/AUDIT_FAMILY_SYNC.md');
      if (file.existsSync()) {
        final content = file.readAsStringSync();
        if (!content.contains(errorText)) {
          file.writeAsStringSync(
            '\n\n## Windows Google Sign-In Runtime Evidence\n- Exception logged: `$errorText` at ${DateTime.now().toIso8601String()}',
            mode: FileMode.append,
          );
        }
      }
    } catch (_) {}
  }
}
