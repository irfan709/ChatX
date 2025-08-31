import 'package:chatx/features/chat/domain/repository/chat_repository.dart';

import '../../../auth/data/model/user_model.dart';

class SendMessageUseCase {
  final ChatRepository repository;

  SendMessageUseCase({required this.repository});

  Future<void> execute({
    required String text,
    required String senderId,
    required String receiverId,
    UserModel? senderUser,
    UserModel? receiverUser,
  }) {
    return repository.sendMessage(
      text: text,
      senderId: senderId,
      receiverId: receiverId,
    );
  }
}
