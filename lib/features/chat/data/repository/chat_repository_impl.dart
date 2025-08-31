import 'package:chatx/features/chat/data/datasource/message_datasource.dart';
import 'package:chatx/features/chat/domain/repository/chat_repository.dart';

import '../../../auth/data/model/user_model.dart';
import '../../domain/entity/chat_room_entity.dart';
import '../../domain/entity/message_entity.dart';

class ChatRepositoryImpl implements ChatRepository {
  final MessageDatasource datasource;

  ChatRepositoryImpl({required this.datasource});

  @override
  Stream<List<MessageEntity>> getChatMessages({required String receiverId}) {
    return datasource.getChatMessages(receiverId: receiverId);
  }

  @override
  Stream<List<ChatRoomEntity>> getChatRooms() {
    return datasource.getChatRooms();
  }

  @override
  Future<void> sendMessage({
    required String text,
    required String senderId,
    required String receiverId,
    UserModel? senderUser,
    UserModel? receiverUser,
  }) {
    return datasource.sendMessage(
      text: text,
      senderId: senderId,
      receiverId: receiverId,
      senderUser: senderUser,
      receiverUser: receiverUser,
    );
  }
}
