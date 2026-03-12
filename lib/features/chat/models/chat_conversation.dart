class ChatConversation {
  final String id;
  final List<String> participants;
  final String? lastMessage;
  final DateTime? updatedAt;

  ChatConversation({
    required this.id,
    required this.participants,
    this.lastMessage,
    this.updatedAt,
  });
}
