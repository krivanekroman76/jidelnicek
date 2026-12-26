import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/strings.dart';
import 'desktop_oauth_strategy.dart';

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
      // Use OAuth 2.0 loopback flow with PKCE for desktop platforms
      return await DesktopOAuthStrategy().signIn();
    } else {
      throw Exception(AppStrings.authUnsupportedPlatform);
    }
  }
}
