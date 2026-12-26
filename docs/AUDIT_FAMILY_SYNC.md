# Audit Report: Startup, Sign-In & Family Cloud Sync

## (a) Startup & Offline (`main.dart`, `local_cache_service.dart`)
- Awaited before `runApp`: `WidgetsFlutterBinding.ensureInitialized()`, `initializeDateFormatting('cs')`, `AppLogger.init()`, `Firebase.initializeApp()`.
- Firebase failure: caught in `main.dart`, `firebaseAvailableProvider` set to `false`.
- Cached session/family: `FirebaseAuthRepository` & `FirestoreFamilyRepository` restore cached session/family via `LocalCacheService` (`AppSettings` table, schemaVersion: 8).
- Offline: app starts without blocking; local Drift DB and cached session/family provide instant offline availability.

## (b) Sign-In Per Platform (`google_sign_in_strategy.dart`, `firebase_auth_repository.dart`)
- Windows Google sign-in: Throws explicit exception because `GoogleSignIn.instance.authenticate()` is unsupported on Windows. Loopback OAuth flow (`googleapis_auth`) was NOT implemented or tested (UNVERIFIED).
- Email/Password: `signInWithEmailAndPassword` & `registerWithEmailAndPassword` implemented. Verification e-mail, password reset, error mapping, and account linking are NOT implemented. No e-mail addresses are written to Firestore (`user_profile.dart`).

## (c) Family Recipe Cloud Sync (`firestore_synced_recipe_repository.dart`)
- Direction: Bidirectional (Firestore snapshots sync to Drift; local mutations sync to `families/{fid}/recipes/{rid}`).
- Trigger: Real-time Firestore snapshot listeners and local repository method calls.
- Conflict & Deletes: Last-write-wins via `.set()` and `.delete()`.
- Leaving/switching: Clears cache / rebinds repository. Offline: Firestore offline queue & Drift storage.

## (d) Firestore Paths & Rules
- Paths: `users/{uid}`, `families/{fid}`, `families/{fid}/members/{uid}`, `invites/{code}` (covered in `firestore.rules`).
- Uncovered paths: `families/{fid}/recipes/{rid}` (missing explicit rules in `firestore.rules`). Rules tests in `firebase/rules-tests` are UNVERIFIED / not run.

## (e) Schema Version & Local Cache
- `schemaVersion`: 8 (`app_database.dart`).
- Local cache: `AppSettings` stores JSON for `auth_cached_user`, `family_cached_family`, `family_cached_members`, alongside Drift relational tables.
