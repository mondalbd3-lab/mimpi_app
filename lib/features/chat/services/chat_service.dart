import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get _myUid => _auth.currentUser?.uid ?? 'demo_web_uid';

  /// deterministic conversationId for 2 users
  String conversationIdForPeer(String peerUid) {
    final a = _myUid;
    final b = peerUid;
    final pair = [a, b]..sort();
    return "${pair[0]}_${pair[1]}";
  }

  /// stream messages (latest at bottom)
  Stream<QuerySnapshot<Map<String, dynamic>>> messageStream({
    required String conversationId,
  }) {
    return _db
        .collection('conversations')
        .doc(conversationId)
        .collection('messages')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  Future<void> sendText({
    required String peerUid,
    required String text,
  }) async {
    final conversationId = conversationIdForPeer(peerUid);
    final now = FieldValue.serverTimestamp();

    final convoRef = _db.collection('conversations').doc(conversationId);
    final msgRef = convoRef.collection('messages').doc();

    await _db.runTransaction((tx) async {
      tx.set(convoRef, {
        'users': [_myUid, peerUid],
        'updatedAt': now,
        'lastMessage': text,
      }, SetOptions(merge: true));

      tx.set(msgRef, {
        'text': text,
        'senderId': _myUid,
        'receiverId': peerUid,
        'createdAt': now,
        'seen': false,
      });
    });
  }

  Future<void> markSeen({
    required String conversationId,
  }) async {
    // lightweight: just mark latest unseen messages to seen
    final snap = await _db
        .collection('conversations')
        .doc(conversationId)
        .collection('messages')
        .where('receiverId', isEqualTo: _myUid)
        .where('seen', isEqualTo: false)
        .get();

    final batch = _db.batch();
    for (final d in snap.docs) {
      batch.update(d.reference, {'seen': true});
    }
    await batch.commit();
  }

  // ✅ Safety
  Future<void> blockUser(String otherUid) async {
    await _db
        .collection('users')
        .doc(_myUid)
        .collection('blocked')
        .doc(otherUid)
        .set({'blockedAt': FieldValue.serverTimestamp()});
  }

  Future<void> reportMessage({
    required String conversationId,
    required String messageId,
    required String peerUid,
    required String text,
  }) async {
    await _db.collection('reports').add({
      'reporterUid': _myUid,
      'peerUid': peerUid,
      'conversationId': conversationId,
      'messageId': messageId,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
      'type': 'message',
    });
  }

  String get myUid => _myUid;
}