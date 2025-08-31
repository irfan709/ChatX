class ChatRoomEntity {
  final String id;
  final String name;
  final String sender;
  final String receiver;
  final String message;
  final DateTime lastUpdated;

  ChatRoomEntity({
    required this.id,
    required this.name,
    required this.sender,
    required this.receiver,
    required this.message,
    required this.lastUpdated,
  });
}
