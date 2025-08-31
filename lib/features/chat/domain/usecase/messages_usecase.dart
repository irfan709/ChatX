import 'package:chatx/features/chat/domain/repository/chat_repository.dart';

import '../entity/message_entity.dart';

class MessagesUseCase {
  final ChatRepository repository;

  MessagesUseCase({required this.repository});

  Stream<List<MessageEntity>> execute({required String receiverId}) {
    return repository.getChatMessages(receiverId: receiverId);
  }
}
