import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../data/auth_service.dart';
import '../../data/biometric_service.dart';
import '../providers/providers.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: ref.read(defaultReminderTimeProvider),
    );
    if (time != null) ref.read(defaultReminderTimeProvider.notifier).set(time);
  }

  // Lock the Care log with the fingerprint (a private screen, Week 13 idea).
  // Changing the lock needs the fingerprint too.
  Future<void> _setLock(bool value) async {
    final ok = await BiometricService().confirm('Confirm to change the lock');
    if (!ok) {
      _snack('Not recognised. The lock was not changed.');
      return;
    }
    ref.read(careLogLockProvider.notifier).set(value);
  }

  void _showInfo(String title, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final delete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text(
          'This permanently deletes your account and all pets, plants, '
          'reminders and photos.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (delete != true || !mounted) return;

    // Hardware feature: ask for the fingerprint before a risky action.
    final ok =
        await BiometricService().confirm('Confirm to delete your account');
    if (!ok) {
      _snack('Not confirmed. Account was not deleted.');
      return;
    }
    try {
      await AuthService.deleteAccount();
      // The router guard sends the user to /login.
    } on FirebaseAuthException catch (e) {
      _snack(AuthService.message(e));
    }
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _testFingerprint() async {
    final ok = await BiometricService().confirm('Verify it is you');
    _snack(ok ? 'Verified' : 'Not recognised');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Account
          const SectionTitle(title: 'Account'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.surface,
                    child:
                        Icon(Icons.person_outline, color: AppColors.primary),
                  ),
                  title: Text(AuthService.email),
                  subtitle: const Text('Signed in'),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.lock_outline),
                  value: ref.watch(careLogLockProvider),
                  activeThumbColor: AppColors.primary,
                  title: const Text('Lock Care log with fingerprint'),
                  subtitle: const Text('Ask for the fingerprint to open it'),
                  onChanged: _setLock,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.fingerprint),
                  title: const Text('Check fingerprint'),
                  subtitle: const Text('Used before deleting your account'),
                  onTap: _testFingerprint,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Reminders
          const SectionTitle(title: 'Reminders'),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              title: const Text('Default reminder time'),
              subtitle: const Text('New reminders start at this time'),
              trailing: Text(
                ref.watch(defaultReminderTimeProvider).format(context),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              onTap: _pickTime,
            ),
          ),

          const SizedBox(height: 20),

          // App
          const SectionTitle(title: 'App'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Privacy policy'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showInfo(
                    'Privacy policy',
                    'PawLeaf stores your pets, plants, reminders and photo '
                    'paths on this phone. Your email and your care log are '
                    'stored in your private Firebase account; only you can '
                    'read them. The camera and the fingerprint are used only '
                    'when you tap their buttons. We do not show ads or share '
                    'your data.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Data credits'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showInfo(
                    'Data credits',
                    'Dog breeds: dog.ceo API (free). Plant and cat care tips '
                    'are written for this app.\n\n'
                    'Care information is general only and is not medical or '
                    'veterinary advice.',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Sign out
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => AuthService.signOut(),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Sign out'),
            ),
          ),

          const SizedBox(height: 12),

          // Delete account (destructive = red)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _confirmDelete,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Delete account'),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
