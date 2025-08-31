class MessageEntity {
  final String id;
  final String message;
  final String sender;
  final String receiver;
  final DateTime timeStamp;

  MessageEntity({
    required this.id,
    required this.message,
    required this.sender,
    required this.receiver,
    required this.timeStamp,
  });
}
