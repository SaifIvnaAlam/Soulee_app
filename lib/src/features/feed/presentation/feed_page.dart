import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/feed/presentation/create_post_page.dart';
import 'package:soulee/src/features/feed/application/fetch_post_cubit/fetch_post_cubit.dart';
import 'package:soulee/src/features/feed/domain/post_dummy_data.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:soulee/src/features/feed/presentation/components/audio_player.dart';
import 'package:soulee/src/features/feed/presentation/post_details_page.dart';
import 'package:soulee/src/features/models/media_model.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';


import '../../feed/presentation/components/post_card.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  static String route = 'feed_page';
  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    context.read<FetchPostCubit>().fetchPost();
    
  }

  Future<void> _init() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    _player.errorStream.listen((e) {
      print('A stream error occurred: $e');
    });
    try {
      await _player.setAudioSource(
        AudioSource.uri(Uri.parse("https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3")),
      );
    } on PlayerException catch (e) {
      log("Error loading audio source: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> singleImages = [
      "https://i.pinimg.com/originals/71/28/3b/71283bb49db55cfee5bb6acd1389c465.jpg",
      "https://d27yqp28rsqhzg.cloudfront.net/follower/fc6af6c0-7674-4bbc-9360-41702b11fea6.jpg",
      "https://i.pinimg.com/736x/3e/d5/98/3ed5987e5f18033214a71d13a2147873.jpg",
      "https://images.unsplash.com/photo-1623364134078-d8bfb38fd84c?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fHJhbmRvbXxlbnwwfHwwfHx8MA%3D%3D",
    ];
    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // FeedRepository().uploadDummyPosts(newPosts);
            context.pushNamed(CreatePostPage.route);
          },
          shape: CircleBorder(),
          backgroundColor: AppColors.primaryColor,
          child: Icon(Icons.add, color: Colors.white),
        ),
        backgroundColor: Colors.white,
        body: BlocBuilder<FetchPostCubit, FetchPostState>(
          builder: (context, state) {
            return state.map(
              loading: (_) => const Center(child: CircularProgressIndicator()),
              error: (_) => const Center(child: Text("Something went wrong")),
              loaded: (data) {

                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Picture", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                        Text("See More"),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 200,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemCount: singleImages.length,
                        itemBuilder:
                            (context, index) => ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                decoration: BoxDecoration(color: Colors.black),
                                width: 200,
                                child: Image.network(singleImages[index], fit: BoxFit.cover),
                              ),
                            ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: const [
                    //     Text("Sounds & Podcast", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                    //     Text("See More"),
                    //   ],
                    // ),
                    const SizedBox(height: 20),
                    // Container(
                    //   decoration: BoxDecoration(
                    //     color: const Color(0xFFe5f4fc),
                    //     borderRadius: BorderRadius.circular(50),
                    //   ),
                    //   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    //   child: Row(
                    //     children: [
                    //       const CircleAvatar(minRadius: 34, backgroundImage: AssetImage('assets/images/jane.png')),
                    //       const SizedBox(width: 15),
                    //       Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    //           Row(
                    //             children: [
                    //               const Text(
                    //                 "Feeling lonely",
                    //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    //               ),
                    //               Container(
                    //                 height: 30,
                    //                 width: 60,
                    //                 decoration: BoxDecoration(
                    //                   border: Border.all(color: Colors.grey),
                    //                   borderRadius: BorderRadius.circular(10),
                    //                 ),
                    //               ),
                    //               Container(
                    //                 height: 30,
                    //                 width: 60,
                    //                 decoration: BoxDecoration(
                    //                   border: Border.all(color: Colors.grey),
                    //                   borderRadius: BorderRadius.circular(10),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           const Text("Nearby friends", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w400)),
                    //           const SizedBox(height: 8),
                    //           Row(
                    //             children: [
                    //               const Text(
                    //                 "Jane Cooper",
                    //                 style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                    //               ),
                    //             ],
                    //           ),
                    //           AudioPlayerWidget(
                    //             audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
                    //           ),
                    // ],
                    // ),
                    // ],
                    // ),
                    // ),
                    const SizedBox(height: 40),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: data.posts.length,
                      itemBuilder: (context, index) {
                        final mediaItems =
                            (data.posts[index].attachment ?? [])
                                .where((url) => url.isNotEmpty) // filter out null or empty URLs
                                .map((url) => MediaModel(url: url, mediaType: MediaType.image, aspectRatioValue: 1.0))
                                .toList();
                        return GestureDetector(
                          onTap: () {
                            context.pushNamed(
                              PostDetailsPage.route,
                              extra: data.posts[index], // your Post object
                            );
                          },
                          child: PostCard(post: data.posts[index], mediaItems: []),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
