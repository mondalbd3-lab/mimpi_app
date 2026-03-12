import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('OTP'),
        backgroundColor: AppColors.primary,
      ),
      body: const Center(
        child: Text('OTP Screen (connect your real flow here)'),
      ),
    );
  }
}