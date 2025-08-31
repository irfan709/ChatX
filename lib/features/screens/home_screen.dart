import 'package:chatx/common/services/navigation_service.dart';
import 'package:chatx/features/auth/presentation/riverpod/provider/auth_provider.dart';
import 'package:chatx/features/chat/presentation/riverpod/provider/chat_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatRoom = ref.watch(chatRoomStream);
    return Scaffold(
      appBar: AppBar(title: Text("ChatX")),
      body: chatRoom.when(
        data: (chatRooms) {
          if (chatRooms.isEmpty) {
            return Center(child: Text("Start chatting to see here"));
          }
          return ListView.builder(
            itemCount: chatRooms.length,
            itemBuilder: (context, index) {
              final chatRoom = chatRooms[index];
              return ListTile(
                title: Text(chatRoom.name),
                subtitle: Text(chatRoom.message),
                trailing: Text(chatRoom.lastUpdated.toString()),
                onTap: () {
                  final user = ref.read(
                    receiverUserProvider(chatRoom.receiver),
                  );

                  user.when(
                    data: (data) {
                      NavigationService.navigateNamed(
                        route: "/chat",
                        arguments: data,
                      );
                    },
                    error: (error, stackTrace) =>
                        Center(child: Text(error.toString())),
                    loading: () => Center(child: CircularProgressIndicator()),
                  );
                },
              );
            },
          );
        },
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        NavigationService.navigateNamed(route: "/contacts");
      }, child: Icon(Icons.add),),
    );
  }
}
