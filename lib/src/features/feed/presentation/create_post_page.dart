import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/helpers/media_picker_helper.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_local_audio_player.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/NavPage/nav_wrapper_page.dart';
import 'package:soulee/src/features/feed/application/create_post_cubit/create_post_cubit.dart';
import 'package:soulee/src/features/feed/application/fetch_post_cubit/fetch_post_cubit.dart';
import 'package:soulee/src/features/feed/application/profile_pic_cubit/profile_pic_cubit.dart';
import 'package:soulee/src/features/video_editor/presentation/video_editor_page.dart';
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

  final MediaPickerHelper _mediaPicker = MediaPickerHelper();

  void _handlePickAudio() async {
    final file = await _mediaPicker.pickAudio();
    if (file != null) {
      setState(() {
        _mediaFile = file;
        _mediaType = 'audio';
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  bool _canPost = false;

  @override
  void initState() {
    super.initState();

    captionController.addListener(_validatePostContent);
  }

  void _validatePostContent() {
    final hasText = captionController.text.trim().isNotEmpty;
    final hasMedia = _mediaFile != null;
    final isValid = hasText || hasMedia;

    if (_canPost != isValid) {
      setState(() {
        _canPost = isValid;
      });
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
      return SizedBox(
        width: double.infinity,
        height: 250,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              FittedBox(
                fit: BoxFit.fitHeight,
                clipBehavior: Clip.hardEdge,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _videoController!.value.isPlaying ? _videoController!.pause() : _videoController!.play();
                    });
                  },
                  child: SizedBox(
                    width: _videoController!.value.size.width,
                    height: _videoController!.value.size.height,
                    child: VideoPlayer(_videoController!),
                  ),
                ),
              ),

              // Progress Bar
              VideoProgressIndicator(
                _videoController!,
                allowScrubbing: true,
                padding: const EdgeInsets.all(8),
                colors: VideoProgressColors(
                  playedColor: Colors.white,
                  bufferedColor: Colors.grey.withOpacity(0.5),
                  backgroundColor: Colors.black26,
                ),
              ),

              // Optional: Play/Pause Icon
              if (!_videoController!.value.isPlaying)
                Center(child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white70)),
            ],
          ),
        ),
      );
    }

    // Audio preview
    if (_mediaType == 'audio') {
      return AppLocalAudioPlayer(file: _mediaFile);
    }

    // Fallback widget
    return const SizedBox.shrink();
  }

  String uploadAttachmentType = '';
  TextEditingController captionController = TextEditingController();
  double _rotationTurns = 0.0;
  @override
  Widget build(BuildContext context) {
    context.read<ProfilePicCubit>().getUserInfo();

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
                style: TextStyle(color: AppColors.primaryColor, fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ),
            const Text("CREATE", style: TextStyle(letterSpacing: 2)),
            GestureDetector(
              onTap:
                  _canPost
                      ? () {
                        context.read<CreatePostCubit>().createPost(
                          caption: captionController.text,
                          attachments: _mediaFile != null ? [_mediaFile!] : [],
                          tags: [''],
                          isVideo:
                              _mediaFile != null
                                  ? [
                                    'mp4',
                                    'mov',
                                    'avi',
                                    'mkv',
                                    'webm',
                                  ].contains(_mediaFile!.path.split('.').last.toLowerCase())
                                  : false,
                        );
                      }
                      : null, // disables tap if not valid
              child: Container(
                decoration: BoxDecoration(
                  color: _canPost ? AppColors.primaryColor : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text("Publish", style: TextStyle(color: Colors.white, fontSize: 15)),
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
                builder: (_) => const Center(child: CircularProgressIndicator()),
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
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Picture on the left
                  BlocBuilder<ProfilePicCubit, ProfilePicState>(
                    builder: (context, state) {
                      return state.map(
                        loading: (value) => Center(child: CircularProgressIndicator.adaptive()),
                        loaded: (value) {
                          return Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundImage: CachedNetworkImageProvider(value.user.imageUrl),
                              ),
                              const SizedBox(width: 5),
                            ],
                          );
                        },
                        error: (value) {
                          return Center(child: Text(value.e));
                        },
                      );
                    },
                  ),

                  // Post Content on the right
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // PrivacyDropdown(),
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

                        // Optional button
                        // ElevatedButton.icon(
                        //   onPressed: _pickMedia,
                        //   icon: const Icon(Icons.attach_file),
                        //   label: const Text('Attach Image or Video'),
                        // ),
                      ],
                    ),
                  ),
                  SpeedDial(
                    direction: SpeedDialDirection.down,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    spacing: 8,
                    spaceBetweenChildren: 8,
                    buttonSize: const Size(44, 44),
                    childrenButtonSize: Size(40, 40),
                    children: [
                      SpeedDialChild(
                        onTap: () {
                          _pickMedia();
                        },
                        shape: CircleBorder(),
                        child: SvgPicture.asset(
                          Assets.speedDialImageIconSvg,
                          height: 30,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SpeedDialChild(
                        onTap: () async {
                          final picker = ImagePicker();
                          final XFile? pickedFile = await picker.pickVideo(source: ImageSource.gallery);

                          if (pickedFile != null) {
                            final path = pickedFile.path.toLowerCase();
                            const videoExtensions = {'.mp4', '.mov', '.avi', '.mkv', '.webm'};

                            final isVideo =
                                pickedFile.mimeType?.startsWith('video') == true ||
                                videoExtensions.any((ext) => path.endsWith(ext));

                            if (isVideo) {
                              final result = await context.pushNamed(
                                VideoEditorPage.route,
                                extra: (videoFile: File(pickedFile.path)),
                              );

                              // edited video
                              if (result != null && result is Map<String, File?>) {
                                final File? editedVideo = result['video'];
                                final File? thumbnail = result['thumbnail'];
                                // inspect(thumbnail);

                                if (editedVideo != null) {
                                  _videoController?.dispose();
                                  _videoController = VideoPlayerController.file(editedVideo)
                                    ..initialize().then((_) {
                                      setState(() {
                                        _mediaFile = editedVideo;
                                        _mediaType = 'video';
                                        _validatePostContent();
                                      });
                                      _videoController!.setLooping(true);
                                      _videoController!.play();
                                    });
                                }
                              }
                            } else {
                              // If not a video => image
                              setState(() {
                                _mediaFile = File(pickedFile.path);
                                _mediaType = 'image';
                                _validatePostContent();
                              });
                            }
                          } else {
                            debugPrint("⚠️ No video selected.");
                          }
                        },
                        shape: const CircleBorder(),
                        child: SvgPicture.asset(
                          Assets.speedDialVideoIconSvg,
                          height: 20,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SpeedDialChild(
                        onTap: () {
                          //TODO audio picker
                          _handlePickAudio();
                        },
                        shape: CircleBorder(),
                        child: SvgPicture.asset(Assets.speedDialMicIconSvg, height: 30, color: AppColors.primaryColor),
                      ),
                    ],

                    onOpen: () {
                      setState(() {
                        _rotationTurns = 0.125;
                      });
                    },
                    onClose: () {
                      setState(() {
                        _rotationTurns = 0.0;
                      });
                    },
                    child: AnimatedRotation(
                      duration: Duration(seconds: 1),
                      turns: _rotationTurns,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.black, width: 2),
                        ),
                        child: Center(child: Icon(Icons.add, color: Colors.black, size: 28)),
                      ),
                    ),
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
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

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
}
