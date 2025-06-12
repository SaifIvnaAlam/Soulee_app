import 'dart:developer';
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
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

import 'package:uuid/uuid.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, required this.name, required this.id, required this.imageUrl, required this.userId});
  static const route = 'chat_page';
  final String name;
  final String imageUrl;
  final String id;
  final String userId;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ChatService _chatService = ChatService();
  final FeedRepository _feedRepository = FeedRepository();

  late String currentUserId;
  bool _isCurrentUserInitialized = false;

  File? _mediaFile;
  String? _mediaType; // 'image' or 'video'
  bool _isSending = false;

  Future<void> _initializeCurrentUser() async {
    var currentUser = await AuthRepository().getCurrentUserData();
    if (currentUser != null && mounted) {
      setState(() {
        currentUserId = currentUser.uuid;
        _isCurrentUserInitialized = true;
      });
    }
  }

  Future<void> _sendMessage() async {
    if (_isSending || (_controller.text.trim().isEmpty && _mediaFile == null)) {
      return;
    }

    setState(() {
      _isSending = true; // Loading indicator
    });

    try {
      List<String> mediaUrls = [];
      MessageType messageType = MessageType.text;

      if (_mediaFile != null) {
        mediaUrls = await _feedRepository.uploadPostAttachments(attachments: [_mediaFile!], postId: 'chat_media');
        messageType = _mediaType == 'image' ? MessageType.image : MessageType.file;
      }

      final text = _controller.text.trim();

      final newMessage = MessageModel(
        id: const Uuid().v4(),
        senderId: currentUserId,
        content: text,
        mediaUrl: mediaUrls.isEmpty ? null : mediaUrls.first,
        type: messageType,
        timestamp: DateTime.now(),
        seenBy: [],
        reactions: {},
      );

      _controller.clear();
      await _chatService.sendMessage(chatId: widget.id, message: newMessage);

      final logMediaUrl = mediaUrls.isNotEmpty ? mediaUrls.first : "No Media";
      log('Message sent by $currentUserId: $text, $logMediaUrl');

      setState(() {
        _mediaFile = null;
        _mediaType = null;
      });
    } catch (e) {
      log("Failed to send message: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to send message.')));
    } finally {
      setState(() {
        _isSending = false;
      });
    }
  }

  Future<void> _pickMedia() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    log('pickedFile: ${pickedFile}');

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

    log('media picked: ${_mediaFile?.path}');
  }

  @override
  void initState() {
    _initializeCurrentUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isCurrentUserInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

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
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isMe ? AppColors.primaryColor : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 6,
                            children: [
                              if (message.mediaUrl != null)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: AppImageViewer(
                                    message.mediaUrl ?? '',
                                    width: MediaQuery.sizeOf(context).width * 0.65,
                                    height: null,
                                  ),
                                ),
                              if (message.content != null && message.content != '')
                                Text(
                                  message.content ?? '',
                                  style: TextStyle(color: isMe ? Colors.white : Colors.black),
                                ),
                            ],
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
              child: ChatInputBar(
                controller: _controller,
                onSend: _sendMessage,
                onPickMedia: _pickMedia,
                mediaFile: _mediaFile,
                mediaType: _mediaType,
                isSending: _isSending,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onPickMedia;
  final File? mediaFile;
  final String? mediaType;
  final bool isSending;

  const ChatInputBar({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onPickMedia,
    this.mediaFile,
    this.mediaType,
    required this.isSending,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (mediaFile != null)
            Container(
              height: 75,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: _buildMediaPreview(),
            ),
          Row(
            children: [
              iconButton(Icons.add),
              const SizedBox(width: 8),
              iconButton(Icons.insert_drive_file),
              const SizedBox(width: 8),
              GestureDetector(onTap: onPickMedia, child: iconButton(Icons.camera_alt)),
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
                          controller: controller,
                          decoration: const InputDecoration(hintText: 'Say Hi', border: InputBorder.none),
                        ),
                      ),
                      Visibility(
                        visible: !isSending,
                        replacement: SizedBox.shrink(),
                        child: IconButton(icon: Icon(Icons.send, color: AppColors.primaryColor), onPressed: onSend),
                      ),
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

  Widget _buildMediaPreview() {
    if (mediaFile == null) return const SizedBox.shrink();

    // Render image preview
    if (mediaType == 'image') {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.file(
          mediaFile!,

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

    // Fallback widget
    return const SizedBox.shrink();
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
