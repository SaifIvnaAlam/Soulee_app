import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/features/NavPage/nav_wrapper_page.dart';
import 'package:soulee/src/features/feed/application/create_post_cubit/create_post_cubit.dart';
import 'package:soulee/src/features/feed/application/fetch_post_cubit/fetch_post_cubit.dart';
import 'package:soulee/src/features/feed/application/profile_pic_cubit/profile_pic_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/attachment_buttons.dart';
import 'package:soulee/src/features/feed/presentation/components/caption_text_field.dart';
import 'package:soulee/src/features/feed/presentation/components/create_post_app_bar.dart';
import 'package:soulee/src/features/feed/presentation/components/media_grid_preview.dart';
import 'package:soulee/src/features/feed/presentation/components/post_author_header.dart';
import 'package:soulee/src/features/video_editor/presentation/video_editor_page.dart';

import '../domain/models/post.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});
  static String route = "create_post_page";

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController _captionController = TextEditingController();

  List<XFile> _mediaFiles = [];
  final Map<String, Uint8List> _videoThumbnails = {};
  PostPrivacy _selectedPrivacy = PostPrivacy.global;
  bool _canPost = false;
  bool _isAttachmentDialOpen = false;

  @override
  void initState() {
    super.initState();
    context.read<ProfilePicCubit>().getUserInfo();
    _captionController.addListener(_validatePostContent);
  }

  @override
  void dispose() {
    _captionController.removeListener(_validatePostContent);
    _captionController.dispose();
    super.dispose();
  }

  void _validatePostContent() {
    final hasText = _captionController.text.trim().isNotEmpty;
    final hasMedia = _mediaFiles.isNotEmpty;
    final isValid = hasText || hasMedia;

    if (_canPost != isValid) {
      setState(() {
        _canPost = isValid;
      });
    }
  }

  void _publishPost() {
    if (!_canPost) return;

    debugPrint("Publishing with privacy: ${_selectedPrivacy.displayName}");

    context.read<CreatePostCubit>().createPost(
      caption: _captionController.text,
      attachments: _mediaFiles.map((xfile) => File(xfile.path)).toList(),
      tags: [''],
      isVideo: _mediaFiles.any((f) => f.path.toLowerCase().endsWith('.mp4')),
      isAudio: false,
      privacy: _selectedPrivacy,
    );
  }

  Future<void> _handlePickImages() async {
    final List<XFile> pickedFiles = await ImagePicker().pickMultiImage();

    if (pickedFiles.isNotEmpty) {
      setState(() {
        _mediaFiles.addAll(pickedFiles);
        _isAttachmentDialOpen = false;
      });
      _validatePostContent();
    }
  }

  Future<void> _handlePickVideo() async {
    final XFile? pickedFile = await ImagePicker().pickVideo(source: ImageSource.gallery);

    if (pickedFile != null && mounted) {
      final result = await context.pushNamed(VideoEditorPage.route, extra: (videoFile: File(pickedFile.path)));

      if (result != null && result is Map<String, File?>) {
        final File? editedVideo = result['video'];
        final File? thumbnailFile = result['thumbnail'];

        if (editedVideo != null && thumbnailFile != null) {
          final thumbnailBytes = await thumbnailFile.readAsBytes();
          setState(() {
            final videoXFile = XFile(editedVideo.path);
            _mediaFiles.add(videoXFile);
            _videoThumbnails[videoXFile.path] = thumbnailBytes;
            _isAttachmentDialOpen = false;
          });
          _validatePostContent();
        } else if (editedVideo != null) {
          setState(() {
            _mediaFiles.add(XFile(editedVideo.path));
            _isAttachmentDialOpen = false;
          });
          _validatePostContent();
        }
      }
    }
  }

  void _removeMediaFile(int index) {
    final fileToRemove = _mediaFiles[index];
    if (_videoThumbnails.containsKey(fileToRemove.path)) {
      _videoThumbnails.remove(fileToRemove.path);
    }

    setState(() {
      _mediaFiles.removeAt(index);
    });
    _validatePostContent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CreatePostAppBar(canPost: _canPost, onPublish: _publishPost),
      body: BlocListener<CreatePostCubit, CreatePostState>(
        listener: (context, state) {
          state.map(
            initial: (_) {},
            loadding:
                (_) => showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => const Center(child: CircularProgressIndicator()),
                ),
            success: (_) {
              context.pushReplacementNamed(NavWrapperPage.route);
              context.read<FetchPostCubit>().fetchPost();
            },
            error: (_) => context.pop(),
          );
        },
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PostAuthorHeader(
                    selectedPrivacy: _selectedPrivacy,
                    onPrivacyChanged: (newValue) {
                      if (newValue != null) {
                        setState(() => _selectedPrivacy = newValue);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  CaptionTextField(controller: _captionController),
                  const SizedBox(height: 20),
                  MediaGridPreview(
                    mediaFiles: _mediaFiles,
                    videoThumbnails: _videoThumbnails,
                    onRemove: _removeMediaFile,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: AttachmentButtons(
                isOpen: _isAttachmentDialOpen,
                onToggle: () => setState(() => _isAttachmentDialOpen = !_isAttachmentDialOpen),
                onPickImages: _handlePickImages,
                onPickVideo: _handlePickVideo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
