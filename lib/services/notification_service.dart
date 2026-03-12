import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _local = FlutterLocalNotificationsPlugin();
  bool _inited = false;

  Future<void> init() async {
    if (kIsWeb) return; // ✅ web এ local notifications skip
    if (_inited) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();

    const settings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    await _local.initialize(
      settings,
      onDidReceiveNotificationResponse: (resp) {},
      onDidReceiveBackgroundNotificationResponse: (resp) {},
    );

    // Android 13+ permission
    await _local
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    _inited = true;
  }

  Future<void> showMessage({
    required int id,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    if (!_inited) await init();

    const androidDetails = AndroidNotificationDetails(
      'messages',
      'Messages',
      channelDescription: 'Chat message notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    const details = NotificationDetails(android: androidDetails, iOS: DarwinNotificationDetails());

    await _local.show(id, title, body, details);
  }
}