import 'package:chatx/features/chat/data/datasource/message_datasource.dart';
import 'package:chatx/features/chat/data/repository/chat_repository_impl.dart';
import 'package:chatx/features/chat/domain/repository/chat_repository.dart';
import 'package:chatx/features/chat/domain/usecase/chatroom_usecase.dart';
import 'package:chatx/features/chat/domain/usecase/messages_usecase.dart';
import 'package:chatx/features/chat/domain/usecase/send_message_usecase.dart';
import 'package:chatx/features/chat/presentation/riverpod/state/chat_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../auth/data/model/user_model.dart';
import '../../../domain/entity/chat_room_entity.dart';
import '../../../domain/entity/message_entity.dart';

class ChatProvider extends StateNotifier<ChatState> {
  final SendMessageUseCase sendMessageUseCase;
  final MessagesUseCase messagesUseCase;
  final ChatRoomUseCase chatRoomUseCase;

  ChatProvider({
    required this.sendMessageUseCase,
    required this.messagesUseCase,
    required this.chatRoomUseCase,
  }) : super(ChatState.initial());

  Future<void> sendMessage({
    required String text,
    required String senderId,
    required String receiverId,
    UserModel? senderUser,
    UserModel? receiverUser,
  }) async {
    try {
      state = state.copyWith(isLoading: true, isLoaded: false, error: '');
      await sendMessageUseCase.execute(
        text: text,
        senderId: senderId,
        receiverId: receiverId,
      );
      state = state.copyWith(isLoading: false, isLoaded: true, error: '');
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoaded: false,
        error: e.toString(),
      );
    }
  }

  Stream<List<MessageEntity>> getMessages({required String receiverId}) {
    return messagesUseCase.execute(receiverId: receiverId);
  }

  Stream<List<ChatRoomEntity>> showChatRooms() {
    return chatRoomUseCase.execute();
  }
}

final dataSourceProvider = Provider(
  (ref) => MessageDatasource(
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  ),
);

final repositoryProvider = Provider<ChatRepository>((ref) {
  final datasource = ref.read(dataSourceProvider);
  return ChatRepositoryImpl(datasource: datasource);
});

final sendMessageUseCaseProvider = Provider((ref) {
  final repository = ref.read(repositoryProvider);
  return SendMessageUseCase(repository: repository);
});

final messagesUseCaseProvider = Provider((ref) {
  final repository = ref.read(repositoryProvider);
  return MessagesUseCase(repository: repository);
});

final chatRoomsProvider = Provider((ref) {
  final repository = ref.read(repositoryProvider);
  return ChatRoomUseCase(repository: repository);
});

final chatRoomStream = StreamProvider<List<ChatRoomEntity>>((ref) {
  final chatProvider = ref.watch(messagesProvider.notifier);
  return chatProvider.showChatRooms();
});

final messagesStream = StreamProvider.family<List<MessageEntity>, String>((
  ref,
  receiverId,
) {
  final chatProvider = ref.watch(messagesProvider.notifier);
  return chatProvider.getMessages(receiverId: receiverId);
});

final messagesProvider = StateNotifierProvider<ChatProvider, ChatState>((ref) {
  final sendMessageUseCase = ref.watch(sendMessageUseCaseProvider);
  final messagesUseCase = ref.watch(messagesUseCaseProvider);
  final chatRoomUseCase = ref.watch(chatRoomsProvider);
  return ChatProvider(
    sendMessageUseCase: sendMessageUseCase,
    messagesUseCase: messagesUseCase,
    chatRoomUseCase: chatRoomUseCase,
  );
});
