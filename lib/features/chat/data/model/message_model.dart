import 'package:chatx/features/chat/domain/entity/message_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel extends MessageEntity {
  MessageModel({
    required super.id,
    required super.message,
    required super.sender,
    required super.receiver,
    required super.timeStamp,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'] as String,
      message: map['message'] as String,
      sender: map['sender'] as String,
      receiver: map['receiver'] as String,
      timeStamp: (map['timeStamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'message': message,
      'sender': sender,
      'receiver': receiver,
      'timeStamp': Timestamp.fromDate(timeStamp),
    };
  }
}
