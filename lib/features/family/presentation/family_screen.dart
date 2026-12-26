import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/firebase/firebase_providers.dart';
import '../../../core/strings.dart';
import '../../../core/utils/app_logger.dart';
import '../../auth/data/auth_providers.dart';
import '../data/family_providers.dart';
import '../domain/family.dart';
import '../domain/invite_code_utils.dart';

/// Screen managing family sharing, membership, and invite codes.
class FamilyScreen extends ConsumerStatefulWidget {
  const FamilyScreen({super.key});

  @override
  ConsumerState<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends ConsumerState<FamilyScreen> {
  final _codeController = TextEditingController();
  bool _isCreating = false;
  bool _isJoining = false;
  bool _isInviting = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  String _formatRemainingTime(DateTime expiresAt) {
    final now = DateTime.now();
    final diff = expiresAt.difference(now);
    if (diff.isNegative) return 'Platnost vypršela';
    if (diff.inDays >= 2) return 'Platí ještě ${diff.inDays} dní';
    if (diff.inDays == 1) return 'Platí ještě 1 den';
    if (diff.inHours >= 2) return 'Platí ještě ${diff.inHours} hodin';
    if (diff.inHours == 1) return 'Platí ještě 1 hodinu';
    if (diff.inMinutes >= 2) return 'Platí ještě ${diff.inMinutes} minut';
    return 'Platnost vyprší za chvíli';
  }

  Future<void> _showCreateFamilyDialog() async {
    final nameController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Vytvořit rodinu'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'Název rodiny'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );

    if (confirmed == true && nameController.text.trim().isNotEmpty) {
      final name = nameController.text.trim();
      AppLogger.userAction('Vytvoření rodiny vyvoláno: $name');
      setState(() => _isCreating = true);
      try {
        await ref.read(familyRepositoryProvider).createFamily(name);
        AppLogger.firebase('Rodina úspěšně vytvořena: $name');
        ref.invalidate(myFamilyStreamProvider);
        ref.invalidate(familyMembersStreamProvider);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Rodina byla úspěšně vytvořena.')),
          );
        }
      } catch (e, stack) {
        AppLogger.error('Chyba při vytváření rodiny', e, stack);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Chyba při vytváření rodiny: $e')),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isCreating = false);
        }
      }
    }
  }

  Future<void> _handleJoinFamily() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) return;

    AppLogger.userAction('Připojení k rodině vyvoláno s kódem: $code');
    setState(() => _isJoining = true);
    try {
      await ref.read(familyRepositoryProvider).joinFamily(code);
      AppLogger.firebase('Připojení k rodině úspěšné');
      ref.invalidate(myFamilyStreamProvider);
      ref.invalidate(familyMembersStreamProvider);
      _codeController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Úspěšně jste se připojili k rodině.')),
        );
      }
    } catch (e, stack) {
      AppLogger.error('Chyba při připojování k rodině', e, stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Nelze se připojit: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isJoining = false);
      }
    }
  }

  Future<void> _handleCreateInvite() async {
    AppLogger.userAction('Vytváření nového kódu pozvánky');
    setState(() => _isInviting = true);
    try {
      final code = await ref.read(familyRepositoryProvider).createInvite();
      AppLogger.firebase('Nová pozvánka vytvořena: $code');
      ref.invalidate(activeInviteStreamProvider);
    } catch (e, stack) {
      AppLogger.error('Chyba při vytváření pozvánky', e, stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Chyba při vytváření pozvánky: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isInviting = false);
      }
    }
  }

  Future<void> _handleLeaveFamily() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Opustit rodinu?'),
        content: const Text('Opravdu chcete opustit tuto rodinu? Vaše členství bude zrušeno.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Opustit'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      AppLogger.userAction('Opouštění rodiny vyvoláno');
      try {
        await ref.read(familyRepositoryProvider).leaveFamily();
        AppLogger.firebase('Opouštění rodiny dokončeno');
        ref.invalidate(myFamilyStreamProvider);
        ref.invalidate(familyMembersStreamProvider);
        ref.invalidate(activeInviteStreamProvider);
      } catch (e, stack) {
        AppLogger.error('Chyba při opouštění rodiny', e, stack);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Chyba při opouštění rodiny: $e')),
          );
        }
      }
    }
  }

  Future<void> _handleDeleteFamily() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Smazat rodinu?'),
        content: const Text('Tato akce je nevratná. Rodina a všichni členové budou odebráni.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Smazat'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      AppLogger.userAction('Mazání rodiny vyvoláno');
      try {
        await ref.read(familyRepositoryProvider).deleteFamily();
        AppLogger.firebase('Smazání rodiny dokončeno');
        ref.invalidate(myFamilyStreamProvider);
        ref.invalidate(familyMembersStreamProvider);
        ref.invalidate(activeInviteStreamProvider);
      } catch (e, stack) {
        AppLogger.error('Chyba při mazání rodiny', e, stack);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Chyba při mazání rodiny: $e')),
          );
        }
      }
    }
  }

  Future<void> _handleRemoveMember(String uid) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Odebrat člena?'),
        content: const Text('Opravdu chcete odebrat tohoto člena z rodiny?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Odebrat'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      AppLogger.userAction('Odebrání člena $uid vyvoláno');
      try {
        await ref.read(familyRepositoryProvider).removeMember(uid);
        AppLogger.firebase('Člen $uid odebrán');
        ref.invalidate(familyMembersStreamProvider);
      } catch (e, stack) {
        AppLogger.error('Chyba při odebírání člena', e, stack);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Chyba při odebírání člena: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFirebaseAvailable = ref.watch(firebaseAvailableProvider);
    final user = ref.watch(authStateStreamProvider).asData?.value;
    final familyAsync = ref.watch(myFamilyStreamProvider);
    final membersAsync = ref.watch(familyMembersStreamProvider);
    final activeInviteAsync = ref.watch(activeInviteStreamProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rodina a sdílení'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: !isFirebaseAvailable
            ? Center(
                child: Text(
                  AppStrings.accountUnavailable,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
              )
            : user == null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Pro rodinné sdílení musíte být přihlášeni.'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => context.push('/settings/account'),
                          child: const Text('Přejít na přihlášení'),
                        ),
                      ],
                    ),
                  )
                : familyAsync.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (err, _) => Center(child: Text('Chyba: $err')),
                    data: (family) {
                      if (family == null) {
                        return Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 400),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Icon(Icons.group_add_outlined, size: 64),
                                const SizedBox(height: 16),
                                Text(
                                  'Nejste členem žádné rodiny',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.titleLarge,
                                ),
                                const SizedBox(height: 24),
                                ElevatedButton.icon(
                                  onPressed: _isCreating ? null : _showCreateFamilyDialog,
                                  icon: _isCreating
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(strokeWidth: 2),
                                        )
                                      : const Icon(Icons.add),
                                  label: const Text('Vytvořit rodinu'),
                                ),
                                const SizedBox(height: 32),
                                const Divider(),
                                const SizedBox(height: 24),
                                TextField(
                                  controller: _codeController,
                                  decoration: const InputDecoration(
                                    labelText: 'Kód pozvánky',
                                    hintText: 'např. ABCDE-FGHIJ',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                OutlinedButton.icon(
                                  onPressed: _isJoining ? null : _handleJoinFamily,
                                  icon: _isJoining
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(strokeWidth: 2),
                                        )
                                      : const Icon(Icons.login),
                                  label: const Text('Připojit se kódem'),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final isOwner = family.ownerUid == user.uid;
                      final members = membersAsync.value ?? const [];
                      final activeInvite = activeInviteAsync.value;

                      return ListView(
                        children: [
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    family.name,
                                    style: theme.textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text('Vlastník: ${isOwner ? 'Vy' : 'Člen'}'),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text('Členové rodiny (${members.length})', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Card(
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: members.length,
                              separatorBuilder: (_, _) => const Divider(height: 1),
                              itemBuilder: (context, index) {
                                final m = members[index];
                                final isMe = m.uid == user.uid;
                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundImage: m.photoUrl != null && m.photoUrl!.isNotEmpty
                                        ? NetworkImage(m.photoUrl!)
                                        : null,
                                    child: (m.photoUrl == null || m.photoUrl!.isEmpty)
                                        ? Text(
                                            m.displayName != null && m.displayName!.isNotEmpty
                                                ? m.displayName![0].toUpperCase()
                                                : '?',
                                          )
                                        : null,
                                  ),
                                  title: Text(m.displayName ?? 'Člen'),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Chip(
                                        label: Text(m.role == FamilyRole.owner ? 'Vlastník' : 'Člen'),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      if (isOwner && !isMe) ...[
                                        const SizedBox(width: 8),
                                        IconButton(
                                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                          onPressed: () => _handleRemoveMember(m.uid),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text('Pozvánka pro členy', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (activeInvite != null) ...[
                                    SelectableText(
                                      InviteCodeUtils.formatCode(activeInvite.code),
                                      style: theme.textTheme.headlineMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 2,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatRemainingTime(activeInvite.expiresAt),
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            Clipboard.setData(
                                              ClipboardData(text: activeInvite.code),
                                            );
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Kód zkopírován do schránky.')),
                                            );
                                          },
                                          icon: const Icon(Icons.copy, size: 18),
                                          label: const Text('Kopírovat'),
                                        ),
                                        const SizedBox(width: 12),
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            // ignore: deprecated_member_use
                                            Share.share(
                                              'Připoj se k mé rodině v aplikaci Jídelníček s kódem: ${activeInvite.code}',
                                            );
                                          },
                                          icon: const Icon(Icons.share, size: 18),
                                          label: const Text('Sdílet'),
                                        ),
                                      ],
                                    ),
                                  ] else ...[
                                    const Text('Žádný aktivní kód. Vytvořte nový kód pro pozvání členů.'),
                                  ],
                                  const SizedBox(height: 12),
                                  ElevatedButton(
                                    onPressed: _isInviting ? null : _handleCreateInvite,
                                    child: _isInviting
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(strokeWidth: 2),
                                          )
                                        : Text(activeInvite == null ? 'Vytvořit kód pozvánky' : 'Vytvořit nový kód'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          if (isOwner) ...[
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                              onPressed: _handleDeleteFamily,
                              icon: const Icon(Icons.delete_forever),
                              label: const Text('Smazat rodinu'),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Vlastník nemůže opustit rodinu bez jejího smazání nebo převodu vlastnictví.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ] else ...[
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(foregroundColor: Colors.orange),
                              onPressed: _handleLeaveFamily,
                              icon: const Icon(Icons.exit_to_app),
                              label: const Text('Opustit rodinu'),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
      ),
    );
  }
}
