import '../../../auth/data/model/user_model.dart';
import '../entity/chat_room_entity.dart';
import '../entity/message_entity.dart';

abstract class ChatRepository {
  Future<void> sendMessage({
    required String text,
    required String senderId,
    required String receiverId,
    UserModel? senderUser,
    UserModel? receiverUser,
  });

  Stream<List<MessageEntity>> getChatMessages({required String receiverId});

  Stream<List<ChatRoomEntity>> getChatRooms();
}
