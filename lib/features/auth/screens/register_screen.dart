import 'package:flutter/material.dart';
import '../../../app/colors.dart';
import '../../../routes/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _pass.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _goOtp() {
    final phone = _phone.text.trim();
    Navigator.pushNamed(
      context,
      AppRoutes.otp,
      arguments: phone.isEmpty ? "01XXXXXXXXX" : phone,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text("রেজিস্টার"),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "নতুন অ্যাকাউন্ট তৈরি করুন",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "তথ্য দিয়ে রেজিস্টার সম্পন্ন করুন",
                    style: TextStyle(fontSize: 14, color: AppColors.muted),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),

                  const _Label("পূর্ণ নাম"),
                  const SizedBox(height: 8),
                  _Input(controller: _name, hint: "আপনার নাম লিখুন"),
                  const SizedBox(height: 16),

                  const _Label("মোবাইল নম্বর"),
                  const SizedBox(height: 8),
                  _Input(controller: _phone, hint: "01XXXXXXXXX", keyboardType: TextInputType.phone),
                  const SizedBox(height: 16),

                  const _Label("ইমেইল (ঐচ্ছিক)"),
                  const SizedBox(height: 8),
                  _Input(controller: _email, hint: "example@email.com", keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 16),

                  const _Label("পাসওয়ার্ড"),
                  const SizedBox(height: 8),
                  _Input(controller: _pass, hint: "••••••••", isPassword: true),
                  const SizedBox(height: 16),

                  const _Label("Confirm Password"),
                  const SizedBox(height: 8),
                  _Input(controller: _confirm, hint: "••••••••", isPassword: true),

                  const SizedBox(height: 24),

                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _goOtp, // ✅ OTP SCREEN OPEN হবে এখান থেকে
                      child: const Text(
                        "রেজিস্টার করুন",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("আগে থেকেই অ্যাকাউন্ট আছে?", style: TextStyle(color: AppColors.muted)),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("লগইন করুন", style: TextStyle(color: AppColors.primary)),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppColors.text,
      ),
    );
  }
}

class _Input extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool isPassword;
  final TextInputType? keyboardType;

  const _Input({
    required this.controller,
    required this.hint,
    this.isPassword = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
        ),
      ),
    );
  }
}