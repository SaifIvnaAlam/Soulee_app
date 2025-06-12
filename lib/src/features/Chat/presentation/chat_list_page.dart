import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Chat/application/fetch_chat_rooms_cubit/fetch_chat_room_list_cubit.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  static const String route = 'chat_list_page';
  @override
  Widget build(BuildContext context) {
    context.read<FetchChatRoomListCubit>().getChatList();
    return Scaffold(
      appBar: AppAppBar(title: 'Message'),
      // appBar: AppBar(title: Text("Messages"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<FetchChatRoomListCubit, FetchChatRoomListState>(
          builder: (context, state) {
            return state.map(
              loading: (_) {
                return Center(child: CircularProgressIndicator.adaptive());
              },
              loaded: (value) {
                return ListView.separated(
                  itemCount: value.chats.length,
                  separatorBuilder: (_, _) => SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    var chat = value.chats[index];
                    return GestureDetector(
                      onTap: () {
                        if (chat.userId == null) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User doesn't exist!")));
                          return;
                        }
                        context.pushNamed(
                          ChatPage.route,
                          extra: (
                            name: chat.otherUserName,
                            id: chat.id,
                            imageUrl: chat.otherUserImage,
                            userId: chat.userId,
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/chat_list_bg.jpg'),
                            fit: BoxFit.fitWidth,
                            opacity: 1,
                            colorFilter: ColorFilter.mode(Colors.black38, BlendMode.colorBurn),
                          ),
                          border: Border.all(width: 1.5, color: AppColors.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(width: 2, color: AppColors.primaryColor),
                                    image: DecorationImage(
                                      image: NetworkImage(value.chats[index].otherUserImage!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                // value.chats[index].otherUserImage != null &&
                                //         value.chats[index].otherUserImage!.isNotEmpty
                                //     ? CircleAvatar(
                                //       radius: 24,
                                //       backgroundImage: NetworkImage(value.chats[index].otherUserImage!),
                                //     )
                                //     : CircleAvatar(
                                //       radius: 24,
                                //       backgroundColor: Colors.grey.shade300,
                                //       child: Icon(Icons.person, color: Colors.white),
                                //     ),
                                SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        value.chats[index].otherUserName ?? 'Unknown User',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            '${value.chats[index].lastMessage}',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  textAlign: TextAlign.right,
                                  Helpers.getTimeAgo(value.chats[index].createdAt!.toDate().toString()),
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300, color: Colors.white),
                                ),
                              ],
                            ),
                          ],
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
      ),
    );
  }
}
