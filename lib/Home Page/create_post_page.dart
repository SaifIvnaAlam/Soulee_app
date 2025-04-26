import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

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

  Future<void> _pickMedia() async {
    final ImagePicker picker = ImagePicker();

    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _mediaFile = File(pickedFile.path);
        _mediaType = pickedFile.mimeType?.startsWith('video') == true ? 'video' : 'image';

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

  void _submitPost() {
    final content = _textController.text.trim();
    if (content.isNotEmpty || _mediaFile != null) {
      // Handle post logic here (e.g., send content and media file to backend)
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Post created successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter text or attach media.')),
      );
    }
  }

  Widget _buildMediaPreview() {
    if (_mediaFile == null) return const SizedBox.shrink();

    if (_mediaType == 'image') {
      return Image.file(_mediaFile!, width: double.infinity, height: 250, fit: BoxFit.cover);
    } else if (_mediaType == 'video' && _videoController != null && _videoController!.value.isInitialized) {
      return AspectRatio(
        aspectRatio: _videoController!.value.aspectRatio,
        child: VideoPlayer(_videoController!),
      );
    }

    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Post"),
        backgroundColor: Colors.red,
        actions: [
          TextButton(
            onPressed: _submitPost,
            child: const Text("Post", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              maxLines: 10,
              decoration: const InputDecoration(
                hintText: "What's on your mind?",
                border: OutlineInputBorder(),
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
      ),
    );
  }
}
