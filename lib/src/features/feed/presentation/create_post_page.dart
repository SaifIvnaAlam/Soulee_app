import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/NavPage/view/nav_wrapper_page.dart';
import 'package:soulee/src/features/feed/application/create_post_cubit/create_post_cubit.dart';
import 'package:soulee/src/features/feed/application/fetch_post_cubit/fetch_post_cubit.dart';
import 'package:video_player/video_player.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});
  static String route = "create_post_page";
  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController _textController = TextEditingController();
  File? _mediaFile;
  String? _mediaType; // 'image' or 'video'
  VideoPlayerController? _videoController;

  @override
  void dispose() {
    _textController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  void _submitPost() {
    final content = _textController.text.trim();
    if (content.isNotEmpty || _mediaFile != null) {
      final newPost = {
        'text': content,
        'mediaFile': _mediaFile,
        'mediaType': _mediaType,
      };

      Navigator.pop(context, newPost); // Pass the post data back to HomePage
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter text or attach media.')),
      );
    }
  }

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
          width: double.infinity,
          height: 250,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Text('Failed to load image');
          },
        ),
      );
    }

    // Render video preview
    if (_mediaType == 'video' && _videoController != null && _videoController!.value.isInitialized) {
      return AspectRatio(aspectRatio: _videoController!.value.aspectRatio, child: VideoPlayer(_videoController!));
    }

    // Fallback widget
    return const SizedBox.shrink();
  }


  TextEditingController captionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: context.pop,
              child: Text(
                "Discard",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Text("CREATE", style: TextStyle(letterSpacing: 2)),
            GestureDetector(
              onTap: () {
                context.read<CreatePostCubit>().createPost(
                  caption: captionController.text,
                  attachments: _mediaFile != null ? [_mediaFile!] : [],
                  tags: [''],
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: Text(
                    "Publish",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: BlocListener<CreatePostCubit, CreatePostState>(
        listener: (context, state) {
          state.map(
            initial: (_) {},
            loadding: (_) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder:
                    (_) => const Center(child: CircularProgressIndicator()),
              );
            },
            success: (_) {
              context.pushReplacementNamed(NavWrapperPage.route);
              context.read<FetchPostCubit>().fetchPost();
            },
            error: (_) {},
          );
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              // Icon(Icons.add),
              Column(
                children: [
                  TextField(
                    controller: captionController,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    expands: false,
                    style: const TextStyle(fontSize: 18),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'What\'s on your mind?',
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildMediaPreview(),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _pickMedia,
                    icon: const Icon(Icons.attach_file),
                    label: const Text('Attach Image or Video'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickMedia() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _mediaFile = File(pickedFile.path);
        _mediaType =
            pickedFile.mimeType?.startsWith('video') == true
                ? 'video'
                : 'image';

        if (_mediaType == 'video') {
          _videoController?.dispose();
          _videoController = VideoPlayerController.file(_mediaFile!)
            ..initialize().then((_) {
              setState(() {});
              _videoController!.setLooping(true);
              _videoController!.play();
            });
        }
      });
    }
  }
}
