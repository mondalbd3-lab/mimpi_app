import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/colors.dart';
import '../../../config/app_config.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  Future<void> _openExternal() async {
    final uri = Uri.parse(AppConfig.termsUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: const Text(
              'এখানে তোমার অ্যাপের Terms & Conditions দেখাবে।\n\n'
              '✅ Play Store এর জন্য ভাল হয় যদি তুমি ওয়েবসাইটে Terms page বানাও '
              'এবং এখানে ইন-অ্যাপ থেকে লিংক করো।\n\n'
              'Note: নিচের বাটন দিয়ে Terms page open হবে।',
              style: TextStyle(height: 1.4),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _openExternal,
            icon: const Icon(Icons.open_in_new),
            label: const Text('Open Terms Page'),
          ),
        ],
      ),
    );
  }
}
