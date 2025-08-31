import 'package:chatx/features/chat/domain/entity/chat_room_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoomModel extends ChatRoomEntity {
  ChatRoomModel({
    required super.id,
    required super.name,
    required super.sender,
    required super.receiver,
    required super.message,
    required super.lastUpdated,
  });

  factory ChatRoomModel.fromMap(Map<String, dynamic> map) {
    return ChatRoomModel(
      id: map['id'],
      name: map['name'],
      sender: map['sender'],
      receiver: map['receiver'],
      message: map['message'],
      lastUpdated: (map['lastUpdated'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'sender': sender,
      'receiver': receiver,
      'message': message,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }
}
