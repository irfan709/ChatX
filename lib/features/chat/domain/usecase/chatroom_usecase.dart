import 'package:chatx/features/chat/domain/repository/chat_repository.dart';

import '../entity/chat_room_entity.dart';

class ChatRoomUseCase {
  final ChatRepository repository;

  ChatRoomUseCase({required this.repository});

  Stream<List<ChatRoomEntity>> execute() {
    return repository.getChatRooms();
  }
}
