import 'package:cloud_firestore/cloud_firestore.dart';

import 'auth_service.dart';

/// ✅ Block / Report helpers
/// Firestore:
/// users/{uid}/blocked/{otherUid}
/// reports/{autoId}
class SafetyService {
  SafetyService._();
  static final SafetyService instance = SafetyService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> blockUser(String otherUid) async {
    final uid = AuthService.uid;
    if (uid == null) return;
    await _db.collection('users').doc(uid).collection('blocked').doc(otherUid).set({
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> unblockUser(String otherUid) async {
    final uid = AuthService.uid;
    if (uid == null) return;
    await _db.collection('users').doc(uid).collection('blocked').doc(otherUid).delete();
  }

  Stream<bool> isBlockedStream({required String uid, required String otherUid}) {
    return _db.collection('users').doc(uid).collection('blocked').doc(otherUid).snapshots().map((d) => d.exists);
  }

  Future<bool> isBlockedOnce({required String uid, required String otherUid}) async {
    final doc = await _db.collection('users').doc(uid).collection('blocked').doc(otherUid).get();
    return doc.exists;
  }

  /// Simple report (Play Store trust)
  Future<void> reportUser({required String reportedUid, String? reason}) async {
    final uid = AuthService.uid;
    if (uid == null) return;
    await _db.collection('reports').add({
      'reporterUid': uid,
      'reportedUid': reportedUid,
      'reason': (reason ?? '').trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  /// ✅ Report a specific message (message-level)
  /// Firestore: reports/{autoId}
  Future<void> reportMessage({
    required String reportedUid,
    required String conversationId,
    required String messageId,
    required String messageText,
    String? reason,
  }) async {
    final uid = AuthService.uid;
    if (uid == null) return;
    await _db.collection('reports').add({
      'type': 'message',
      'reporterUid': uid,
      'reportedUid': reportedUid,
      'conversationId': conversationId,
      'messageId': messageId,
      'messageText': messageText,
      'reason': (reason ?? '').trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
