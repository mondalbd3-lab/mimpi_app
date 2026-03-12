import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/colors.dart';
import '../../../config/app_config.dart';
import '../../../routes/app_routes.dart';
import '../../../services/auth_service.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  Future<void> _openTerms() async {
    final uri = Uri.parse(AppConfig.termsUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _openPrivacy() async {
    final uri = Uri.parse(AppConfig.privacyPolicyUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete account?'),
          content: const Text(
            'এই কাজটা করলে আপনার অ্যাকাউন্ট ডিলিট করার চেষ্টা করা হবে।\n\nনোট: Firebase অনেক সময় “recent login” চাইতে পারে। তখন আবার login করে চেষ্টা করতে হবে।',
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
          ],
        );
      },
    );

    if (ok != true) return;
    try {
      await AuthService.deleteAccount();
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false);
      }
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Delete failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = AuthService.uid;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text('My Account', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 14),
            const Text('Mimpi User', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(uid == null ? 'Anonymous' : 'UID: $uid', style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 30),

            // ✅ Privacy + Delete (Play Store)
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: const Text('Terms & Conditions'),
                    subtitle: Text(AppConfig.termsUrl),
                    onTap: _openTerms,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: const Text('Privacy Policy'),
                    subtitle: Text(AppConfig.privacyPolicyUrl),
                    onTap: _openPrivacy,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.block_outlined),
                    title: const Text('Blocked users'),
                    subtitle: const Text('Unblock list'),
                    onTap: () => Navigator.pushNamed(context, AppRoutes.unblock),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.delete_forever_outlined, color: Colors.red),
                    title: const Text('Delete Account', style: TextStyle(color: Colors.red)),
                    subtitle: const Text('Permanently delete your account'),
                    onTap: () => _confirmDelete(context),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () async {
                  await AuthService.signOut();
                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false);
                  }
                },
                child: const Text('Logout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
