import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage {
  final String id;
  final String text;
  final String senderId;
  final String receiverId;
  final DateTime createdAt;
  final bool seen;

  // UI helper
  final bool isMe;

  ChatMessage({
    required this.id,
    required this.text,
    required this.senderId,
    required this.receiverId,
    required this.createdAt,
    required this.seen,
    required this.isMe,
  });

  String get timeLabel {
    final h = createdAt.hour.toString().padLeft(2, '0');
    final m = createdAt.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }

  static ChatMessage fromMap(
    String id,
    Map<String, dynamic> map, {
    required String myUid,
  }) {
    final ts = map['createdAt'];
    DateTime dt;
    if (ts is Timestamp) {
      dt = ts.toDate();
    } else if (ts is int) {
      dt = DateTime.fromMillisecondsSinceEpoch(ts);
    } else {
      dt = DateTime.now();
    }

    final sender = (map['senderId'] ?? '').toString();
    final receiver = (map['receiverId'] ?? '').toString();

    return ChatMessage(
      id: id,
      text: (map['text'] ?? '').toString(),
      senderId: sender,
      receiverId: receiver,
      createdAt: dt,
      seen: (map['seen'] ?? false) == true,
      isMe: sender == myUid,
    );
  }
}