import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Chat/presentation/call_screen_page.dart';
import 'package:soulee/src/features/Chat/domain/models/message_model.dart';
import 'package:soulee/src/features/Chat/infrastructure/chat_service.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:soulee/src/sandbox/call_test.dart';

import 'package:uuid/uuid.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({
    super.key,
    required this.name,
    required this.id,
    required this.imageUrl,
    required this.userId,
    // required this.currentUserId,
  });
  static const route = 'chat_page';
  final String name;
  final String imageUrl;
  final String id;
  final String userId;
  // final String currentUserId;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ChatService _chatService = ChatService();
  String currentUserId = '';
  Future<void> _sendMessage({File? media}) async {
    var currentUser = await AuthRepository().getCurrentUserData();
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      currentUserId = currentUser!.uuid;
    });

    final newMessage = MessageModel(
      id: const Uuid().v4(),
      senderId: currentUser!.uuid,
      content: text,
      mediaUrl: null,
      type: MessageType.text,
      timestamp: DateTime.now(),
      seenBy: [],
      reactions: {},
    );

    _chatService.sendMessage(chatId: widget.id, message: newMessage);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatAppBar(
        currentUserId: currentUserId,
        userid: widget.userId,
        userName: widget.name,
        profileImageUrl: widget.imageUrl,
        onBack: () => Navigator.pop(context),
      ),

      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage('assets/images/chat_bg.png'),
            fit: BoxFit.cover,
            opacity: 1,
            colorFilter: ColorFilter.mode(Colors.black45, BlendMode.colorBurn),
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<List<MessageModel>>(
                stream: _chatService.getMessages(widget.id),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final messages = snapshot.data ?? [];
                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      final isMe = message.senderId == currentUserId;
                      return Align(
                        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: isMe ? AppColors.primaryColor : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            message.content ?? '',
                            style: TextStyle(color: isMe ? Colors.white : Colors.black),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: ChatInputBar(controller: _controller, onSend: _sendMessage),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatInputBar extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const ChatInputBar({super.key, required this.controller, required this.onSend});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  Widget _buildMediaPreview() {
    // Return nothing if _mediaFile is null or has an empty path
    if (_mediaFile == null || _mediaFile!.path.isEmpty) {
      return const SizedBox.shrink();
    }

    // Render image preview
    if (_mediaType == 'image') {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.file(
          _mediaFile!,

          // width: double.infinity,
          // height: 250,
          fit: BoxFit.fitHeight,
          errorBuilder: (context, error, stackTrace) {
            return const Text('Failed to load image');
          },
        ),
      );
    }

    // Render video preview
    // if (_mediaType == 'video' && _videoController != null && _videoController!.value.isInitialized) {
    //   return SizedBox(
    //     width: double.infinity,
    //     height: 250,
    //     child: ClipRRect(
    //       borderRadius: BorderRadius.circular(12),
    //       child: Stack(
    //         alignment: Alignment.bottomCenter,
    //         children: [
    //           FittedBox(
    //             fit: BoxFit.fitHeight,
    //             clipBehavior: Clip.hardEdge,
    //             child: GestureDetector(
    //               onTap: () {
    //                 setState(() {
    //                   _videoController!.value.isPlaying ? _videoController!.pause() : _videoController!.play();
    //                 });
    //               },
    //               child: SizedBox(
    //                 width: _videoController!.value.size.width,
    //                 height: _videoController!.value.size.height,
    //                 child: VideoPlayer(_videoController!),
    //               ),
    //             ),
    //           ),

    //           // Progress Bar
    //           VideoProgressIndicator(
    //             _videoController!,
    //             allowScrubbing: true,
    //             padding: const EdgeInsets.all(8),
    //             colors: VideoProgressColors(
    //               playedColor: Colors.white,
    //               bufferedColor: Colors.grey.withOpacity(0.5),
    //               backgroundColor: Colors.black26,
    //             ),
    //           ),

    //           // Optional: Play/Pause Icon
    //           if (!_videoController!.value.isPlaying)
    //             Center(child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white70)),
    //         ],
    //       ),
    //     ),
    //   );
    // }

    // Fallback widget
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_mediaFile != null)
            Container(
              height: 75,
              width: double.infinity,
              color: Colors.white.withValues(alpha: 0.22),
              child: _buildMediaPreview(),
            ),
          Row(
            children: [
              iconButton(Icons.add),
              const SizedBox(width: 8),
              iconButton(Icons.insert_drive_file),
              const SizedBox(width: 8),
              GestureDetector(onTap: _pickMedia, child: iconButton(Icons.camera_alt)),
              const SizedBox(width: 8),
              iconButton(Icons.mic),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: widget.controller,
                          decoration: const InputDecoration(hintText: 'Say Hi', border: InputBorder.none),
                        ),
                      ),
                      IconButton(icon: const Icon(Icons.send, color: Color(0xFFFF675C)), onPressed: widget.onSend),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  File? _mediaFile;
  String? _mediaType; // 'image' or 'video'
  Future<void> _pickMedia() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _mediaFile = File(pickedFile.path);
        _mediaType = pickedFile.mimeType?.startsWith('video') == true ? 'video' : 'image';

        // if (_mediaType == 'video') {
        //   _videoController?.dispose();
        //   _videoController = VideoPlayerController.file(_mediaFile!)
        //     ..initialize().then((_) {
        //       setState(() {});
        //       _videoController!.setLooping(true);
        //       _videoController!.play();
        //     });
        // }
      });
    }
  }

  Widget iconButton(IconData icon) {
    return Container(
      decoration: const BoxDecoration(color: Color(0xFFFF675C), shape: BoxShape.circle),
      padding: const EdgeInsets.all(10),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String userName;
  final String profileImageUrl;
  final VoidCallback onBack;
  final String userid;
  final String currentUserId;

  const ChatAppBar({
    super.key,
    required this.userName,
    required this.profileImageUrl,
    required this.onBack,
    required this.currentUserId,
    required this.userid,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            IconButton(icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black), onPressed: onBack),
            // CircleAvatar(radius: 24, backgroundImage: NetworkImage(profileImageUrl)),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(width: 2, color: AppColors.primaryColor),
                image: DecorationImage(image: NetworkImage(profileImageUrl), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(userName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
            Wrap(
              children: [
                _roundIcon(Icons.info),
                GestureDetector(
                  onTap: () {
                    final callId = const Uuid().v4();
                    context.pushNamed(
                      CallScreen.route,
                      extra: (
                        name: userName,
                        imageUrl: profileImageUrl,
                        callId: callId,
                        isCaller: true,
                        isVideoCall: false,
                        localId: currentUserId,
                        remoteId: userid,
                      ),
                    );
                  },
                  child: _roundIcon(Icons.call),
                ),
                GestureDetector(
                  onTap: () {
                    //TODO video call
                    // final callId = const Uuid().v4();
                    // context.pushNamed(
                    //   CallScreen.route,
                    //   extra: (
                    //     name: userName,
                    //     imageUrl: profileImageUrl,
                    //     callId: callId,
                    //     isCaller: true,
                    //     isVideoCall: true,
                    //     localId: currentUserId,
                    //     remoteId: userid,
                    //   ),
                    // );
                  },
                  child: _roundIcon(Icons.videocam),
                ),
                _roundIcon(Icons.person),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _roundIcon(IconData icon, [String? badge]) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF675C)),
          child: Icon(icon, color: Colors.white, size: 16),
        ),
        if (badge != null)
          Positioned(
            right: 2,
            top: 2,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Text(
                badge,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFFFF675C)),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90);
}
