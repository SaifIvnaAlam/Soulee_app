import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/NavPage/nav_wrapper_page.dart';
import 'package:soulee/src/features/feed/application/create_post_cubit/create_post_cubit.dart';
import 'package:soulee/src/features/feed/application/profile_pic_cubit/profile_pic_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/app_chip.dart';
import 'package:soulee/src/features/feed/presentation/components/attachment_buttons.dart';
import 'package:soulee/src/features/feed/presentation/components/caption_text_field.dart';
import 'package:soulee/src/features/feed/presentation/components/create_post_app_bar.dart';
import 'package:soulee/src/features/feed/presentation/components/media_grid_preview.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';
import 'package:soulee/src/features/feed/presentation/components/user_header.dart';
import 'package:soulee/src/features/video_editor/presentation/video_editor_page.dart';

import '../domain/models/post.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key, this.bindedPost});
  static String route = "create_post_page";

  final Post? bindedPost;

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController _captionController = TextEditingController();

  List<XFile> _mediaFiles = [];
  final Map<String, Uint8List> _videoThumbnails = {};
  PostPrivacy _selectedPrivacy = PostPrivacy.GLOBAL;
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

    context.read<CreatePostCubit>().createPost(
      caption: _captionController.text,
      attachments: _mediaFiles.map((xfile) => File(xfile.path)).toList(),
      tags: [],
      isVideo: _mediaFiles.any((f) => f.path.toLowerCase().endsWith('.mp4')),
      isAudio: false,
      privacy: widget.bindedPost?.privacy ?? _selectedPrivacy,
      bindedPost: widget.bindedPost,
    );

    // Immediately navigate back to the feed.
    if (context.canPop()) {
      context.pop();
    } else {
      // Fallback if it can't be popped (e.g., deep link)
      context.goNamed(NavWrapperPage.route);
    }
  }

  bool _containsVideo() {
    return _mediaFiles.any((f) => f.path.toLowerCase().endsWith('.mp4'));
  }

  Future<void> _handlePickImages() async {
    if (_containsVideo()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Remove the video to add images.'), backgroundColor: AppColors.primaryColor),
      );
      return;
    }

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
    // Restrict users to upload only one video at a time
    if (_mediaFiles.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('You can only upload one video.'), backgroundColor: AppColors.primaryColor),
      );
      return;
    }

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
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserHeader(
                  canSetPrivacy: widget.bindedPost == null,
                  selectedPrivacy: widget.bindedPost?.privacy ?? _selectedPrivacy,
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
                if (widget.bindedPost != null)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.65, color: AppColors.gray, strokeAlign: 10),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: PostCard(post: widget.bindedPost!),
                  ),
              ],
            ),
          ),
          if (widget.bindedPost == null)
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
      floatingActionButton: _buildBottomOptions(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  bool isPostSelected = true;
  toggleIsPostSelected(bool val) {
    setState(() {
      isPostSelected = val;
    });
  }

  Widget _buildBottomOptions() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Expanded(child: AppChip(text: 'Context', isSelected: true, hasBorder: true, onTap: () {})),
              Expanded(child: AppChip(text: 'Source', isSelected: false, hasBorder: true, onTap: () {})),
              Expanded(child: AppChip(text: 'Link', isSelected: false, hasBorder: true, onTap: () {})),
              Expanded(child: AppChip(text: 'Dedicate', isSelected: false, hasBorder: true, onTap: () {})),
              Expanded(child: AppChip(text: 'Add', isSelected: false, hasBorder: true, onTap: () {})),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(width: 0.7, color: Colors.black87),
          ),
          padding: EdgeInsets.all(4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              AppChip(text: 'POST', isSelected: isPostSelected, onTap: () => toggleIsPostSelected(true)),
              AppChip(text: 'STORY', isSelected: !isPostSelected, onTap: () => toggleIsPostSelected(false)),
            ],
          ),
        ),
      ],
    );
  }
}
