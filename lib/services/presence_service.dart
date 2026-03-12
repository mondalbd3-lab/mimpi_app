import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'auth_service.dart';

/// ✅ Firestore presence
/// users/{uid}:
///   online: bool
///   lastSeen: Timestamp
///   createdAt: Timestamp
///   updatedAt: Timestamp
///   fcmToken: String (optional)
class PresenceService {
  PresenceService._();
  static final PresenceService instance = PresenceService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  Timer? _heartbeat;

  DocumentReference<Map<String, dynamic>>? get _userRef {
    final uid = AuthService.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid);
  }

  /// call on app start/resume
  Future<void> goOnline() async {
    final ref = _userRef;
    if (ref == null) return;

    // create / merge
    await ref.set(
      {
        'online': true,
        'updatedAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );

    // heartbeat: keep updatedAt fresh
    _heartbeat?.cancel();
    _heartbeat = Timer.periodic(const Duration(seconds: 25), (_) {
      ref.set(
        {
          'online': true,
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    });
  }

  /// call on pause/detach
  Future<void> goOffline() async {
    final ref = _userRef;
    _heartbeat?.cancel();
    _heartbeat = null;
    if (ref == null) return;

    await ref.set(
      {
        'online': false,
        'lastSeen': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Stream<UserPresence?> presenceStream(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      final data = doc.data();
      if (data == null) return null;
      final online = (data['online'] == true);
      final ts = data['lastSeen'];
      DateTime? lastSeen;
      if (ts is Timestamp) lastSeen = ts.toDate();
      return UserPresence(online: online, lastSeen: lastSeen);
    });
  }
}

class UserPresence {
  final bool online;
  final DateTime? lastSeen;
  const UserPresence({required this.online, required this.lastSeen});
}
