import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/strings.dart';

abstract interface class GoogleSignInStrategy {
  Future<UserCredential?> signIn();
}

class PlatformGoogleSignInStrategy implements GoogleSignInStrategy {
  @override
  Future<UserCredential?> signIn() async {
    if (kIsWeb) {
      final googleProvider = GoogleAuthProvider();
      return await FirebaseAuth.instance.signInWithPopup(googleProvider);
    } else if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        throw Exception(AppStrings.authUnsupportedPlatform);
      }
      final account = await GoogleSignIn.instance.authenticate();
      final googleAuth = account.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      return await FirebaseAuth.instance.signInWithCredential(credential);
    } else if (defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux) {
      const clientId = String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_ID');
      const clientSecret = String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_SECRET');

      if (clientId.isEmpty || clientSecret.isEmpty) {
        throw Exception(
          AppStrings.authMissingDesktopConfig(
            'GOOGLE_DESKTOP_CLIENT_ID',
            'GOOGLE_DESKTOP_CLIENT_SECRET',
          ),
        );
      }

      final id = ClientId(clientId, clientSecret);
      final scopes = ['openid', 'email', 'profile'];

      final client = await clientViaUserConsent(
        id,
        scopes,
        (url) async {
          final uri = Uri.parse(url);
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        },
      ).timeout(
        const Duration(minutes: 3),
        onTimeout: () {
          throw TimeoutException(AppStrings.authCancelled);
        },
      );

      final idToken = client.credentials.idToken;
      final accessToken = client.credentials.accessToken.data;

      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: accessToken,
      );

      return await FirebaseAuth.instance.signInWithCredential(credential);
    } else {
      throw Exception(AppStrings.authUnsupportedPlatform);
    }
  }
}
