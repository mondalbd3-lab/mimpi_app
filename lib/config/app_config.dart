class AppConfig {
  /// ✅ Play Store requirement: Privacy Policy URL
  /// এখানে তোমার ওয়েবসাইটে privacy-policy page link বসাও.
  static const String privacyPolicyUrl = 'https://example.com/privacy-policy';

  /// ✅ In-app Terms & Conditions URL (optional)
  static const String termsUrl = 'https://example.com/terms';

  /// Optional: Support email (Report/Help)
  static const String supportEmail = 'support@example.com';

  /// ✅ Anti-spam: প্রতি user প্রতি মিনিটে সর্বোচ্চ কয়টা message পাঠাতে পারবে
  static const int chatSendMaxPerMinute = 20;

  /// ✅ Anti-spam window (seconds)
  static const int chatSendWindowSeconds = 60;
}
