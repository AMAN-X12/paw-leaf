import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../data/auth_service.dart';
import '../../data/biometric_service.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool allowNotifications = true;
  TimeOfDay defaultTime = const TimeOfDay(hour: 9, minute: 0);
  String theme = 'System';

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: defaultTime,
    );
    if (time != null) setState(() => defaultTime = time);
  }

  Future<void> _pickTheme() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Theme'),
        children: ['System', 'Light', 'Dark']
            .map(
              (t) => SimpleDialogOption(
                onPressed: () => Navigator.of(dialogContext).pop(t),
                child: Row(
                  children: [
                    Expanded(child: Text(t)),
                    if (t == theme) const Icon(Icons.check, size: 18),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
    // UI only: the theme is applied app-wide later.
    if (choice != null) setState(() => theme = choice);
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
    final ok = await BiometricService().confirm('Confirm to delete your account');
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
                ListTile(
                  leading: const Icon(Icons.fingerprint),
                  title: const Text('Check fingerprint lock'),
                  subtitle: const Text('Used before deleting your account'),
                  onTap: _testFingerprint,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Notifications
          const SectionTitle(title: 'Notifications'),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: allowNotifications,
                  activeThumbColor: AppColors.primary,
                  title: const Text('Allow notifications'),
                  onChanged: (value) {
                    setState(() => allowNotifications = value);
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Default reminder time'),
                  trailing: Text(
                    defaultTime.format(context),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  onTap: _pickTime,
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Blocked? Open system settings'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () {
                    // Opening system settings comes with the notifications work.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('System settings will open here later'),
                      ),
                    );
                  },
                ),
              ],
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
                  title: const Text('Theme'),
                  trailing: Text(
                    theme,
                    style: const TextStyle(color: AppColors.secondaryText),
                  ),
                  onTap: _pickTheme,
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Privacy policy'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showInfo(
                    'Privacy policy',
                    'The full policy will open in the browser later.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Data credits'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showInfo(
                    'Data credits',
                    'Species data from Trefle, TheDogAPI and TheCatAPI.\n\n'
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
