import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/app.dart';
import 'core/utils/app_logger.dart';
import 'core/utils/startup_trace.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('cs');
  await AppLogger.init();

  StartupTrace.instance.start();
  AppLogger.info('Jídelníček app initialization started (non-blocking startup)');

  // Initialize Firebase in background behind state provider; never block runApp/network.
  unawaited(_initFirebaseInBackground());

  runApp(
    const ProviderScope(
      child: JidelnicekApp(),
    ),
  );
}

Future<void> _initFirebaseInBackground() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Configure Firestore persistence explicitly
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );

    const useEmulator =
        bool.fromEnvironment('USE_FIREBASE_EMULATOR', defaultValue: false);
    if (useEmulator) {
      final host = defaultTargetPlatform == TargetPlatform.android && !kIsWeb
          ? '10.0.2.2'
          : 'localhost';
      await FirebaseAuth.instance.useAuthEmulator(host, 9099);
      FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
      AppLogger.firebase('Connected to Firebase Emulators at $host');
    }

    StartupTrace.instance.markFirebaseReady();
    AppLogger.firebase('Firebase initialization successful in background');

    // We can update provider container if we had a ref, but container is managed by ProviderScope.
    // Instead, riverpod container or providers observe readiness via initialization state.
  } catch (e) {
    AppLogger.warning('Firebase initialization skipped or failed: $e');
  }
}
