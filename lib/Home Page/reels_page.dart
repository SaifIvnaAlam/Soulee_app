import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/media_model.dart';
import 'package:share_plus/share_plus.dart';

class ReelsPage extends StatefulWidget {
  const ReelsPage({super.key});

  @override
  State<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends State<ReelsPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  List<VideoPlayerController> _controllers = [];
  final List<String> _flowerEmojis = ['🌸', '🌺', '🌹', '🌼', '🌷', '💐'];
  int _currentEmojiIndex = 0;
  final List<MediaModel> _mediaItems = [
    const MediaModel(
      url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      mediaType: MediaType.video,
      aspectRatioValue: 0.5625, // 9:16 aspect ratio
      thumbnailUrl: 'https://picsum.photos/1200/800',
    ),
    const MediaModel(
      url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
      mediaType: MediaType.video,
      aspectRatioValue: 0.5625, // 9:16 aspect ratio
      thumbnailUrl: 'https://picsum.photos/1200/801',
    ),
    const MediaModel(
      url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      mediaType: MediaType.video,
      aspectRatioValue: 0.5625, // 9:16 aspect ratio
      thumbnailUrl: 'https://picsum.photos/1200/802',
    ),
    const MediaModel(
      url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
      mediaType: MediaType.video,
      aspectRatioValue: 0.5625, // 9:16 aspect ratio
      thumbnailUrl: 'https://picsum.photos/1200/803'
    ),
    const MediaModel(
      url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
      mediaType: MediaType.video,
      aspectRatioValue: 0.5625, // 9:16 aspect ratio
      thumbnailUrl: 'https://picsum.photos/1200/804'
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  Future<void> _initializeControllers() async {
    _controllers = _mediaItems
        .map((media) => VideoPlayerController.network(media.url))
        .toList();

    for (var controller in _controllers) {
      await controller.initialize();
      controller.setLooping(true);
    }

    if (mounted && _controllers.isNotEmpty) {
      setState(() {});
      _controllers[0].play();
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    if (_currentPage != index && _controllers.isNotEmpty) {
      _controllers[_currentPage].pause();
      _controllers[index].play();
      setState(() => _currentPage = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: _controllers.isEmpty || !_controllers[0].value.isInitialized
        ? const Center(child: CircularProgressIndicator(color: Colors.white))
        : PageView.builder(
            scrollDirection: Axis.vertical,
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: _controllers.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                alignment: Alignment.bottomCenter,
                children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_controllers[index].value.isPlaying) {
                      _controllers[index].pause();
                    } else {
                      _controllers[index].play();
                    }
                  });
                },
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controllers[index].value.size.width,
                    height: _controllers[index].value.size.height,
                    child: VideoPlayer(_controllers[index]),
                  ),
                ),
              ),
              Positioned(
                right: 16,
                bottom: 100,
                child: Column(
                  children: [
                    _buildCircleButton(Icons.favorite, '23.5k'),
                    const SizedBox(height: 16),
                    _buildCircleButton(Icons.comment, '58', iconAssetPath: 'assets/images/chat3.png', isCommentButton: true),
                    const SizedBox(height: 16),
                    _buildCircleButton(Icons.share, '4.1k', iconAssetPath: 'assets/images/person3.png'),
                  ],
                ),
              ),
              Positioned(
                left: 16,
                right: 72,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage('assets/images/user.jpg'), // make sure the asset exists!
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          '@username',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('Follow'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Check out this amazing video! 🎥 #trending #viral',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCircleButton(IconData icon, String count, {String? iconAssetPath, bool isCommentButton = false}) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            if (icon == Icons.favorite) {
              setState(() {
                _currentEmojiIndex = (_currentEmojiIndex + 1) % _flowerEmojis.length;
              });
            } else if (icon == Icons.share) {
              Share.share(
                '''
Check out this beautiful post on Soulee! 🌸

"The riverine country of Bangladesh is one of the most densely populated countries in the world."

#Nature #Beautiful #Forest
''',
                subject: 'Soulee Post',
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black45,
            ),
            child: icon == Icons.favorite
              ? Text(_flowerEmojis[_currentEmojiIndex], style: const TextStyle(fontSize: 28))
              : isCommentButton && iconAssetPath != null
                ? Image.asset(iconAssetPath, width: 28, height: 28, color: Colors.white)
                : Icon(icon, color: Colors.white, size: 28),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          count,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
