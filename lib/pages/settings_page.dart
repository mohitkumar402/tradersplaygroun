// lib/pages/settings_page.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // UI state
  bool pushNotifications = true;
  bool emailNotifications = false;
  bool twoFactor = true;
  bool biometric = false;
  bool darkMode = false;

  // Mock profile fields
  String displayName = 'Mohit Kumar';
  String email = 'mohit@example.com';

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      pushNotifications = prefs.getBool('pushNotifications') ?? true;
      emailNotifications = prefs.getBool('emailNotifications') ?? false;
      twoFactor = prefs.getBool('twoFactor') ?? true;
      biometric = prefs.getBool('biometric') ?? false;
      darkMode = prefs.getBool('darkMode') ?? false;
      displayName = prefs.getString('displayName') ?? displayName;
      email = prefs.getString('email') ?? email;
    });
  }

  Future<void> _saveBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<void> _saveProfile(String name, String mail) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('displayName', name);
    await prefs.setString('email', mail);
    setState(() {
      displayName = name;
      email = mail;
    });
  }

  Future<void> _logout() async {
    // Clear any saved auth tokens (example key)
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_auth'); // adapt key to your app's auth key
    // Optionally clear all prefs with prefs.clear();

    // Navigate to login and remove all previous routes
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete account'),
        content: const Text('This will permanently delete your account and all data. Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirmed == true) {
      // Perform deletion flow (API call) — here we only clear local storage as demo
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Account deleted (demo).')));
      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
    }
  }

  Future<void> _showEditProfile() async {
    final nameController = TextEditingController(text: displayName);
    final emailController = TextEditingController(text: email);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 8),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Save')),
        ],
      ),
    );

    if (saved == true) {
      await _saveProfile(nameController.text.trim(), emailController.text.trim());
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated')));
    }
  }

  Future<void> _changePassword() async {
    final oldController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Change password'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: oldController, decoration: const InputDecoration(labelText: 'Current password'), obscureText: true),
              const SizedBox(height: 8),
              TextField(controller: newController, decoration: const InputDecoration(labelText: 'New password'), obscureText: true),
              const SizedBox(height: 8),
              TextField(controller: confirmController, decoration: const InputDecoration(labelText: 'Confirm new password'), obscureText: true),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final a = newController.text;
              final b = confirmController.text;
              if (a.isEmpty || a.length < 6) {
                ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Choose a stronger password (min 6 chars)')));
                return;
              }
              if (a != b) {
                ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
                return;
              }
              Navigator.of(ctx).pop(true);
            },
            child: const Text('Change'),
          ),
        ],
      ),
    );

    if (result == true) {
      // Call your password-change API here. For demo show success.
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password changed (demo)')));
    }
  }

  Future<void> _showBankDetails() async {
    final bankCtrl = TextEditingController();
    final accountCtrl = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Bank details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: bankCtrl, decoration: const InputDecoration(labelText: 'Bank name')),
            const SizedBox(height: 8),
            TextField(controller: accountCtrl, decoration: const InputDecoration(labelText: 'Account number')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Save')),
        ],
      ),
    );

    if (saved == true) {
      // Save bank details — demo only
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bank details saved (demo)')));
    }
  }

  Future<void> _exportData() async {
    // Mock export
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Account data exported (demo)')));
  }

  Future<void> _clearCache() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear cache'),
        content: const Text('Clear local cached data? This cannot be undone (demo).'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Clear')),
        ],
      ),
    );
    if (confirmed == true) {
      final prefs = await SharedPreferences.getInstance();
      // clear selective cache keys if needed, here we use just a demo approach
      await prefs.remove('cached_market'); // example
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cache cleared')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).brightness == Brightness.dark ? const Color(0xFF0B0E13) : const Color(0xFFF7F9FB);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildUserInfoSection(),

              const SizedBox(height: 16),

              // Notifications
              _sectionHeader('Notifications'),
              SwitchListTile(
                value: pushNotifications,
                onChanged: (v) {
                  setState(() {
                    pushNotifications = v;
                  });
                  _saveBool('pushNotifications', v);
                },
                title: const Text('Push Notifications'),
                subtitle: const Text('Instant alerts for price moves and news'),
                secondary: const Icon(Icons.notifications_active_outlined),
              ),
              SwitchListTile(
                value: emailNotifications,
                onChanged: (v) {
                  setState(() {
                    emailNotifications = v;
                  });
                  _saveBool('emailNotifications', v);
                },
                title: const Text('Email Notifications'),
                subtitle: const Text('Newsletters and statements'),
                secondary: const Icon(Icons.email_outlined),
              ),

              const SizedBox(height: 8),

              // Security
              _sectionHeader('Security'),
              ListTile(
                leading: const Icon(Icons.lock_outline),
                title: const Text('Change Password'),
                subtitle: const Text('Update your login password'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _changePassword,
              ),
              SwitchListTile(
                value: twoFactor,
                onChanged: (v) {
                  setState(() {
                    twoFactor = v;
                  });
                  _saveBool('twoFactor', v);
                },
                title: const Text('Two-factor authentication'),
                subtitle: const Text('Adds extra security to your account'),
                secondary: const Icon(Icons.security),
              ),
              SwitchListTile(
                value: biometric,
                onChanged: (v) {
                  setState(() {
                    biometric = v;
                  });
                  _saveBool('biometric', v);
                },
                title: const Text('Use biometric'),
                subtitle: const Text('Unlock with fingerprint/face (mock)'),
                secondary: const Icon(Icons.fingerprint),
              ),

              const SizedBox(height: 8),

              // Accounts & Bank
              _sectionHeader('Accounts'),
              ListTile(
                leading: const Icon(Icons.account_balance_wallet),
                title: const Text('Bank details'),
                subtitle: const Text('Manage linked bank accounts'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _showBankDetails,
              ),

              const SizedBox(height: 8),

              // Preferences
              _sectionHeader('Preferences'),
              SwitchListTile(
                value: darkMode,
                onChanged: (v) {
                  setState(() {
                    darkMode = v;
                  });
                  _saveBool('darkMode', v);
                  // NOTE: This toggles a saved flag; to make theme app-wide,
                  // connect this with an app-level state or provider.
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Theme preference saved (demo)')));
                },
                title: const Text('Dark mode'),
                subtitle: const Text('Use the dark theme across the app'),
                secondary: const Icon(Icons.brightness_6_outlined),
              ),

              const SizedBox(height: 8),

              // Data & Support
              _sectionHeader('Data & Support'),
              ListTile(
                leading: const Icon(Icons.download_outlined),
                title: const Text('Export account data'),
                subtitle: const Text('Download your account data (JSON)'),
                onTap: _exportData,
                trailing: const Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Clear cache'),
                subtitle: const Text('Remove local cached data'),
                onTap: _clearCache,
                trailing: const Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help & FAQs'),
                subtitle: const Text('Support articles and contact'),
                onTap: () {
                  // open help screen or external link
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Help opened (demo)')));
                },
                trailing: const Icon(Icons.chevron_right),
              ),

              const SizedBox(height: 16),

              // Danger zone
              _sectionHeader('Danger Zone', color: Colors.redAccent),
              ListTile(
                leading: const Icon(Icons.warning_amber_outlined, color: Colors.redAccent),
                title: const Text('Delete account', style: TextStyle(color: Colors.redAccent)),
                subtitle: const Text('Permanently delete account and all data.'),
                onTap: _confirmDeleteAccount,
                trailing: const Icon(Icons.chevron_right, color: Colors.redAccent),
              ),

              const SizedBox(height: 20),

              // Logout
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Logout'),
                        content: const Text('Are you sure you want to logout?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
                          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Logout')),
                        ],
                      ),
                    );
                    if (ok == true) {
                      await _logout();
                    }
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.deepPurple,
            child: Text(displayName.isNotEmpty ? displayName[0] : '?', style: const TextStyle(color: Colors.white, fontSize: 24)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(displayName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(email, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: _showEditProfile,
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        // Example: open subscription details / membership
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Membership details (demo)')));
                      },
                      icon: const Icon(Icons.workspace_premium_outlined),
                      label: const Text('Membership'),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color ?? Colors.black87)),
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Theme.of(context).brightness == Brightness.dark ? Colors.black26 : Colors.grey.shade300,
          blurRadius: 8,
          offset: const Offset(0, 3),
        )
      ],
    );
  }
}
