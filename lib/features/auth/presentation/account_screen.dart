import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/firebase/firebase_error_mapper.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../../core/strings.dart';
import '../../../core/utils/app_logger.dart';
import '../data/auth_providers.dart';
import '../data/user_profile_providers.dart';
import '../domain/auth_repository.dart';

/// Screen managing user account, Google Sign-In, and Email/Password authentication.
class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSigningIn = false;
  bool _isRegistering = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleGoogleSignIn() async {
    AppLogger.userAction('Přihlášení přes Google vyvoláno');
    setState(() => _isSigningIn = true);
    try {
      final user = await ref.read(authRepositoryProvider).signInWithGoogle().timeout(
        const Duration(seconds: 20),
        onTimeout: () => throw TimeoutException('Vypršel časový limit přihlašování.'),
      );
      if (user != null) {
        AppLogger.firebase('Google sign-in successful: ${user.uid}');
        unawaited(
          ref.read(userProfileRepositoryProvider).syncUserProfile(user).timeout(
            const Duration(seconds: 5),
            onTimeout: () {},
          ),
        );
      }
    } catch (e, stack) {
      AppLogger.error('Google sign-in failed', e, stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.authFailed} ${FirebaseErrorMapper.mapError(e)}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSigningIn = false);
      }
    }
  }

  Future<void> _handleEmailAuth() async {
    if (!_formKey.currentState!.validate()) return;

    final actionName = _isRegistering ? 'Registrace e-mailem' : 'Přihlášení e-mailem';
    AppLogger.userAction('$actionName vyvolána');

    setState(() => _isSigningIn = true);
    try {
      final authRepo = ref.read(authRepositoryProvider);
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      AuthUser? user;
      if (_isRegistering) {
        user = await authRepo.registerWithEmailAndPassword(email, password).timeout(
          const Duration(seconds: 15),
          onTimeout: () => throw TimeoutException('Vypršel časový limit pro registraci.'),
        );
      } else {
        user = await authRepo.signInWithEmailAndPassword(email, password).timeout(
          const Duration(seconds: 15),
          onTimeout: () => throw TimeoutException('Vypršel časový limit pro přihlášení.'),
        );
      }

      if (user != null) {
        AppLogger.firebase('$actionName úspěšná: ${user.uid}');
        unawaited(
          ref.read(userProfileRepositoryProvider).syncUserProfile(user).timeout(
            const Duration(seconds: 5),
            onTimeout: () {},
          ),
        );
      }
    } catch (e, stack) {
      AppLogger.error('$actionName selhala', e, stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.authFailed} ${FirebaseErrorMapper.mapError(e)}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSigningIn = false);
      }
    }
  }

  Future<void> _handlePasswordReset() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Zadejte prosím e-mailovou adresu pro obnovení hesla.')),
      );
      return;
    }
    try {
      await ref.read(authRepositoryProvider).sendPasswordResetEmail(email);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('E-mail pro obnovení hesla byl odeslán.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FirebaseErrorMapper.mapError(e))),
        );
      }
    }
  }

  Future<void> _handleResendVerification() async {
    try {
      await ref.read(authRepositoryProvider).sendEmailVerification();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ověřovací e-mail byl znovu odeslán.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FirebaseErrorMapper.mapError(e))),
        );
      }
    }
  }

  Future<void> _handleSignOut() async {
    AppLogger.userAction('Odhlášení uživatele vyvoláno');
    await ref.read(authRepositoryProvider).signOut();
  }

  @override
  Widget build(BuildContext context) {
    final isFirebaseAvailable = ref.watch(firebaseAvailableProvider);
    final authStateAsync = ref.watch(authStateStreamProvider);
    final authRepo = ref.read(authRepositoryProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.accountTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isFirebaseAvailable) ...[
              Card(
                color: theme.colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: theme.colorScheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          AppStrings.accountUnavailable,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              authStateAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Center(child: Text('${AppStrings.authFailed}\n$err')),
                data: (user) {
                  if (_isSigningIn) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (user == null) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: _handleGoogleSignIn,
                          icon: const Icon(Icons.login),
                          label: const Text(AppStrings.signInWithGoogle),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            const Expanded(child: Divider()),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                AppStrings.orDivider,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            const Expanded(child: Divider()),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextFormField(
                                controller: _emailController,
                                decoration: const InputDecoration(
                                  labelText: AppStrings.emailLabel,
                                  prefixIcon: Icon(Icons.email_outlined),
                                  border: OutlineInputBorder(),
                                ),
                                keyboardType: TextInputType.emailAddress,
                                validator: (val) {
                                  if (val == null || val.trim().isEmpty || !val.contains('@')) {
                                    return 'Zadejte platný e-mail';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _passwordController,
                                decoration: const InputDecoration(
                                  labelText: AppStrings.passwordLabel,
                                  prefixIcon: Icon(Icons.lock_outline),
                                  border: OutlineInputBorder(),
                                ),
                                obscureText: true,
                                validator: (val) {
                                  if (val == null || val.length < 6) {
                                    return 'Heslo musí mít alespoň 6 znaků';
                                  }
                                  return null;
                                },
                              ),
                              const Align(
                                alignment: Alignment.centerRight,
                                child: SizedBox.shrink(),
                              ),
                              TextButton(
                                onPressed: _handlePasswordReset,
                                child: const Text('Zapomenuté heslo?'),
                              ),
                              const SizedBox(height: 12),
                              FilledButton(
                                onPressed: _handleEmailAuth,
                                child: Text(
                                  _isRegistering
                                      ? AppStrings.registerButton
                                      : AppStrings.loginButton,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: () {
                                  setState(() => _isRegistering = !_isRegistering);
                                },
                                child: Text(
                                  _isRegistering
                                      ? AppStrings.switchToLogin
                                      : AppStrings.switchToRegister,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          AppStrings.accountSignedOutNote,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    );
                  }

                  final verified = authRepo.isEmailVerified;

                  return Column(
                    children: [
                      const SizedBox(height: 24),
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: user.photoUrl != null && user.photoUrl!.isNotEmpty
                            ? NetworkImage(user.photoUrl!)
                            : null,
                        child: (user.photoUrl == null || user.photoUrl!.isEmpty)
                            ? Text(
                                user.displayName != null && user.displayName!.isNotEmpty
                                    ? user.displayName![0].toUpperCase()
                                    : '?',
                                style: theme.textTheme.headlineMedium,
                              )
                            : null,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        user.displayName ?? 'Uživatel',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (!verified) ...[
                        Card(
                          color: theme.colorScheme.errorContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                const Text('Váš e-mail nebyl dosud ověřen.'),
                                const SizedBox(height: 8),
                                OutlinedButton(
                                  onPressed: _handleResendVerification,
                                  child: const Text('Znovu odeslat ověřovací e-mail'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      OutlinedButton.icon(
                        onPressed: _handleSignOut,
                        icon: const Icon(Icons.logout),
                        label: const Text(AppStrings.signOut),
                      ),
                    ],
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
