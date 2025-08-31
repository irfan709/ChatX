import 'package:chatx/features/auth/data/model/user_model.dart';
import 'package:chatx/features/auth/domain/entity/user_entity.dart';
import 'package:chatx/features/chat/data/model/chat_room_model.dart';
import 'package:chatx/features/chat/data/model/message_model.dart';
import 'package:chatx/features/chat/domain/entity/chat_room_entity.dart';
import 'package:chatx/features/chat/domain/entity/message_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';

class MessageDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  MessageDatasource({required this.firestore, required this.auth});

  Future<void> sendMessage({
    required String text,
    required String senderId,
    required String receiverId,
    UserEntity? senderUser,
    UserEntity? receiverUser,
  }) async {
    final uuid = Uuid();
    final messageId = uuid.v4();
    final now = FieldValue.serverTimestamp();

    final message = MessageModel(
      id: messageId,
      message: text,
      sender: senderId,
      receiver: receiverId,
      timeStamp: DateTime.now(),
    ).toMap()..['timeStamp'] = now;

    final senderMessageRef = firestore
        .collection("users")
        .doc(senderId)
        .collection("chats")
        .doc(receiverId)
        .collection("messages")
        .doc(messageId);

    final receiverMessageRef = firestore
        .collection("users")
        .doc(receiverId)
        .collection("chats")
        .doc(senderId)
        .collection("messages")
        .doc(messageId);

    final senderChatRoomRef = firestore
        .collection("users")
        .doc(senderId)
        .collection("chatRooms")
        .doc(receiverId);

    final receiverChatRoomRef = firestore
        .collection("users")
        .doc(receiverId)
        .collection("chatRooms")
        .doc(senderId);

    final chatRoomId = _getChatRoomId(senderId, receiverId);

    if (senderUser == null) {
      final senderSnapshot = await firestore
          .collection("users")
          .doc(senderId)
          .get();
      final senderData = senderSnapshot.data();
      if (senderData == null) throw Exception("Sender not found");
      senderUser = UserModel.fromMap(senderData);
    }

    if (receiverUser == null) {
      final receiverSnapshot = await firestore
          .collection("users")
          .doc(receiverId)
          .get();
      final receiverData = receiverSnapshot.data();
      if (receiverData == null) throw Exception("Receiver not found");
      receiverUser = UserModel.fromMap(receiverData);
    }

    final senderChatRoom = ChatRoomModel(
      id: chatRoomId,
      name: receiverUser.name,
      sender: senderId,
      receiver: receiverId,
      message: text,
      lastUpdated: DateTime.now(),
    ).toMap()..['lastUpdated'] = now;

    final receiverChatRoom = ChatRoomModel(
      id: chatRoomId,
      name: senderUser.name,
      sender: senderId,
      receiver: receiverId,
      message: text,
      lastUpdated: DateTime.now(),
    ).toMap()..['lastUpdated'] = now;

    final batch = firestore.batch();

    batch.set(senderMessageRef, message);
    batch.set(receiverMessageRef, message);
    batch.set(senderChatRoomRef, senderChatRoom);
    batch.set(receiverChatRoomRef, receiverChatRoom);

    await batch.commit();
  }

  Stream<List<MessageEntity>> getChatMessages({required String receiverId}) {
    final currentUser = auth.currentUser;
    if (currentUser == null) return const Stream.empty();

    return firestore
        .collection("users")
        .doc(currentUser.uid)
        .collection("chats")
        .doc(receiverId)
        .collection("messages")
        .orderBy('timeStamp', descending: false)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return MessageModel.fromMap(doc.data());
          }).toList();
        });
  }

  Stream<List<ChatRoomEntity>> getChatRooms() {
    final currentUser = auth.currentUser;
    if (currentUser == null) return const Stream.empty();

    return firestore
        .collection("users")
        .doc(currentUser.uid)
        .collection("chatRooms")
        .snapshots()
        .asyncMap((snapshot) async {
          final futures = snapshot.docs.map((doc) async {
            final chatContact = ChatRoomModel.fromMap(doc.data());
            final receiverSnapshot = await firestore
                .collection("users")
                .doc(chatContact.receiver)
                .get();
            final user = UserModel.fromMap(receiverSnapshot.data()!);
            return ChatRoomEntity(
              id: chatContact.id,
              name: user.name,
              sender: chatContact.sender,
              receiver: chatContact.receiver,
              message: chatContact.message,
              lastUpdated: chatContact.lastUpdated,
            );
          });

          return await Future.wait(futures);
        });
  }

  String _getChatRoomId(String senderId, String receiverId) {
    final id = [senderId, receiverId]..sort();
    return '${id[0]}_${id[1]}';
  }
}
