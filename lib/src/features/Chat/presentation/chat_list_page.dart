import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/components/primary_scaffold.dart';
import 'package:soulee/src/features/Chat/application/fetch_chat_rooms_cubit/fetch_chat_room_list_cubit.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  static const String route = 'chat_list_page';
  @override
  Widget build(BuildContext context) {
    context.read<FetchChatRoomListCubit>().getChatList();
    return Scaffold(
      appBar: AppBar(title: Text("Messages"), centerTitle: true),
      body: BlocBuilder<FetchChatRoomListCubit, FetchChatRoomListState>(
        builder: (context, state) {
          return state.map(
            loading: (_) {
              return Center(child: CircularProgressIndicator.adaptive());
            },
            loaded: (value) {
              return ListView.builder(
                itemCount: value.chats.length,
                itemBuilder: (context, index) {
                  var chat = value.chats[index];
                  return GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        ChatPage.route,
                        extra: (
                          name: value.chats[index].otherUserName,
                          id: value.chats[index].id,
                          imageUrl: chat.otherUserImage,
                          userId: chat.userId,
                        ),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.all(10),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                value.chats[index].otherUserImage != null &&
                                        value.chats[index].otherUserImage!.isNotEmpty
                                    ? CircleAvatar(
                                      radius: 24,
                                      backgroundImage: NetworkImage(value.chats[index].otherUserImage!),
                                    )
                                    : CircleAvatar(
                                      radius: 24,
                                      backgroundColor: Colors.grey.shade300,
                                      child: Icon(Icons.person, color: Colors.white),
                                    ),
                                SizedBox(width: 20),
                                Text(
                                  value.chats[index].otherUserName ?? 'Unknown User',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Message: ${value.chats[index].lastMessage}" ?? '',
                                  style: TextStyle(fontSize: 16),
                                ),

                                Text(Helpers.getTimeAgo(value.chats[index].createdAt.toString())),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
            error: (_) {
              return Center(child: Text("No chat found"));
            },
          );
        },
      ),
    );
  }
}
