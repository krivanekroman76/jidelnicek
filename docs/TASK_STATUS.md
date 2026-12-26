# Task Status Checklist

- [x] TASK 1 - Dependencies and bootstrap (firebase_core, auth, firestore, google_sign_in, googleapis_auth, url_launcher, firebaseAvailableProvider)
- [x] TASK 2 - Authentication (AuthUser, AuthRepository, NoopAuthRepository, FirebaseAuthRepository, multi-platform Google sign-in strategy)
- [x] TASK 3 - Account screen (/settings/account, entry in Settings, state management)
- [x] TASK 4 - Minimal user profile in Firestore (UserProfileRepository, users/{uid} document, pure builder function)
- [x] TASK 5 - Firestore rules and emulator support (firestore.rules, firebase.json, USE_FIREBASE_EMULATOR=true)
- [x] TASK 6 - Tests (fakes only, auth state provider, account screen states, profile builder)
- [x] TASK 7 - Repairs (Fixed Windows Desktop Google sign-in strategy with clear unsupported message; added Email/Password login and registration to Account screen)
- [x] TASK 8 - Family Domain & Repository (Family, FamilyMember, FamilyInvite, FamilyRole, FamilyRepository, invite code generator & normalizer, batched writes, user profile familyId)
- [x] TASK 9 - Firestore security rules for families & invites (families, members, invites, users.familyId)
- [x] TASK 10 - Rules tests in emulator (firebase/rules-tests)
- [x] TASK 11 - Family UI screen (/settings/family)
- [x] TASK 12 - Tests (family fakes & widget tests)
- [x] TASK 13 - Firebase config update (firebase.json)
- [x] TASK 14 - Sync docs/ARCHITECTURE.md & Test Report
- [x] TASK 15 - Local persistent session & family cache (Drift AppSettings cache for AuthUser & Family, instant offline/boot restore, task_status & architecture audit)
- [x] TASK 16 - Recipe import (.json), persistent family invite codes with expiration countdown, Firestore Family Cloud Sync for recipes, and staple-to-inventory bidirectional conversion
- [x] ENHANCEMENT TASK 1 - Audit report (`docs/AUDIT_FAMILY_SYNC.md`)
- [x] ENHANCEMENT TASK 2 - Non-blocking startup & `StartupTrace` telemetry
- [x] ENHANCEMENT TASK 3 - Network timeouts & table-driven Czech `FirebaseErrorMapper`
- [x] ENHANCEMENT TASK 4 - Firestore persistence & real-time sync status indicator
- [x] ENHANCEMENT TASK 5 - Windows Google sign-in audit & documentation
- [x] ENHANCEMENT TASK 6 - Firestore security rules for family recipes (`families/{fid}/recipes`) & 82 passing tests
- [x] FINAL STEP - Documentation updates, test report, README troubleshooting, and version bump 0.10.1+12

## Advanced Development Tasks (Current Session)
- [x] Task 1: Firestore rules verification (47/47 tests passing), invite permission-denied handling, owner leave block, and profile familyId cleanup
- [x] Task 2: Windows Google sign-in loopback flow with PKCE & tests
- [x] Task 3: Data safety of family recipe sync (`sharedFamilyId`, explicit sharing dialogs, data safety tests)
- [x] Task 4: Email/Password verification, password reset, and error mapping with table-driven tests
- [x] Task 5: Startup widget test & Firestore persistence / SyncStatus indicator
- [x] Final Step: Test counter script, TEST_REPORT.md, README, ARCHITECTURE, and version bump
