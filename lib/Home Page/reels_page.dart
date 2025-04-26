import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/media_model.dart';

class ReelsPage extends StatefulWidget {
  const ReelsPage({super.key});

  @override
  State<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends State<ReelsPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  List<VideoPlayerController> _controllers = [];
  final List<MediaModel> _mediaItems = [
    const MediaModel(
      url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      mediaType: MediaType.video,
      aspectRatio: '9:16',
      thumbnailUrl: 'https://picsum.photos/1200/800',
    ),
    // You can add more MediaModel items here if needed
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
    if (_controllers.isEmpty || !_controllers[0].value.isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        controller: _pageController,
        onPageChanged: _onPageChanged,
        itemCount: _controllers.length,
        itemBuilder: (context, index) {
          return Stack(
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
                child: Center(
                  child: AspectRatio(
                    aspectRatio: _controllers[index].value.aspectRatio,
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
                    _buildCircleButton(Icons.comment, '1.2k'),
                    const SizedBox(height: 16),
                    _buildCircleButton(Icons.share, '4.1k'),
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

  Widget _buildCircleButton(IconData icon, String count) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black45,
          ),
          child: Icon(icon, color: Colors.white, size: 28),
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
