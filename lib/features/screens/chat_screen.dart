import 'package:chatx/common/services/local_notifications.dart';
import 'package:chatx/common/services/push_notification_service.dart';
import 'package:chatx/features/auth/domain/entity/user_entity.dart';
import 'package:chatx/features/auth/presentation/riverpod/provider/auth_provider.dart';
import 'package:chatx/features/chat/presentation/riverpod/provider/chat_provider.dart';
import 'package:chatx/features/screens/user_chats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final UserEntity user;

  const ChatScreen({super.key, required this.user});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  TextEditingController message = TextEditingController();

  @override
  void initState() {
    super.initState();
    message.addListener(_onMessageChanged);
  }

  @override
  void dispose() {
    message.removeListener(_onMessageChanged);
    message.dispose();
    super.dispose();
  }

  void _onMessageChanged() {
    setState(() {});
  }

  void _sendMessage() {
    final messageText = message.text.toString();

    if (messageText.isEmpty) {
      return;
    }

    final user = ref.read(currentUserProvider);
    user.when(
      data: (user) async {
        await ref
            .read(messagesProvider.notifier)
            .sendMessage(
              text: messageText,
              senderId: user!.id,
              receiverId: widget.user.id,
            );

        final pushNotification = PushNotificationService();
        final recipientFcmToken = widget.user.fcm ?? '';
        if (recipientFcmToken.isNotEmpty) {
          pushNotification.sendPushNotification(
            fcmToken: recipientFcmToken,
            title: user.name,
            body: messageText,
          );
        }
        LocalNotifications.showNotification(
          title: user.name,
          body: messageText,
          payload: '{"senderId":"${user.id}","message":"$messageText"}',
        );
      },
      error: (error, stackTrace) {},
      loading: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            widget.user.name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.video_call)),
          IconButton(onPressed: () {}, icon: Icon(Icons.call)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: UserChats(receiverId: widget.user.id)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.emoji_emotions_outlined, color: Colors.grey),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: message,
                            decoration: InputDecoration(
                              hintText: "Message",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Icon(Icons.attach_file, color: Colors.grey),
                        SizedBox(width: 8),
                        Icon(Icons.camera_alt, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 8),
                InkWell(
                  onTap: _sendMessage,
                  child: CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: message.text.toString().isEmpty
                        ? Icon(Icons.mic, color: Colors.white)
                        : Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
