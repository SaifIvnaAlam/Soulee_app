



import 'package:flutter/material.dart';

import '../../components/post_card.dart';
import '../../models/media_model.dart';

class MainFeed extends StatefulWidget {
  const MainFeed({super.key});

  @override
  State<MainFeed> createState() => _MainFeedState();
}

class _MainFeedState extends State<MainFeed> {
  final List<Map<String, dynamic>> _posts = [];

  @override
  void initState() {
    super.initState();
    // Add sample posts
    _posts.addAll([
      {
        'text': 'Enjoying a beautiful day!',
        'media': [
          const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatioValue: 1.0),
          const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatioValue: 1.5),
          const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatioValue: 1.0),
          const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatioValue: 1.5),
        ],
        'tags': ['Nature', 'Beautiful', 'Forest'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'John Doe', 'username': '@johndoe'},
      },



        {
          'text': 'Enjoying a nice day!',
          'media': [
            const MediaModel(url: 'https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3', mediaType: MediaType.audio, aspectRatioValue: 1.5),
          ],
          'tags': ['Nature', 'Beautiful', 'Forest'],
          'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
          'user': {'name': 'Haylee Pena', 'username': '@hayleepena'},
        },







      {
        'text': 'Enjoying a beautiful day!',
        'media': [
          const MediaModel(url: 'https://picsum.photos/1200/800', mediaType: MediaType.image, aspectRatioValue: 1.5),
        ],
        'tags': ['Nature', 'Beautiful', 'Forest'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'Haylee Pena', 'username': '@hayleepena'},
      },
      {
        'text': 'Enjoying a beautiful day!',
        'media': [
          const MediaModel(url: 'https://picsum.photos/800/800', mediaType: MediaType.image, aspectRatioValue: 1.0)
        ],
        'tags': ['Nature', 'Beautiful', 'Forest'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'Gracie Fields', 'username': '@graciefields'},
      },
      {
        'text': 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using Content here, content here, making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for lorem ipsum will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).',
        'tags': ['Writing', 'Text', 'Aesthetic'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'user': {'name': 'Josie Herrera', 'username': '@josieherrera'},
      },
      {
        'text': 'Check out this amazing video!',
        'media': [
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 1,//0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 1,//0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 1,//0.5625,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
        ],
        'tags': ['Content', 'Video', 'Creative'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Jane Smith', 'username': '@janesmith'},
      },
      {
        'text': 'Check out this amazing video!',
        'media': [
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 1,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
        ],
        'tags': ['Content', 'Video', 'Creative'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Jane Smith', 'username': '@janesmith'},
      },
      {
        'text': 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which dont look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isnt anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet. It uses a dictionary of over 200 Latin words, combined with a handful of model sentence structures, to generate Lorem Ipsum which looks reasonable. The generated Lorem Ipsum is therefore always free from repetition, injected humour, or non-characteristic words etc.',
        'tags': ['Friend', 'Area', 'essay'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Liliana Dodson', 'username': '@lilianadodsaon'},
      },
      {
        'text': 'Check out this amazing video!',
        'media': [
          const MediaModel(
            url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
            mediaType: MediaType.video,
            aspectRatioValue: 1,
            thumbnailUrl: 'https://picsum.photos/1200/800',
          ),
        ],
        'tags': ['Content', 'Video', 'Creative'],
        'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
        'user': {'name': 'Yamileth Booker', 'username': '@yamilethbooker'},
      },
    ]);
  }

  void _addNewPost(Map<String, dynamic> post) {
    setState(() {
      _posts.insert(0, post);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[400],
      child: ListView.builder(
        // padding: const EdgeInsets.all(12),
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemCount: _posts.length,
        itemBuilder: (context, index) => PostCard(
          text: _posts[index]['text'],
          mediaItems: _posts[index]['media'],
          tags: List<String>.from(_posts[index]['tags']),
          timestamp: _posts[index]['timestamp'],
          user: _posts[index]['user'],
        ),
      ),
    );
  }
}