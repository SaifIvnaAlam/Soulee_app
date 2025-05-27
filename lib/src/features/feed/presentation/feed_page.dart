import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';
import 'package:soulee/src/features/feed/presentation/components/post_actions.dart';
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
        AudioSource.uri(
          Uri.parse(
            "https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3",
          ),
        ),
      );
    } on PlayerException catch (e) {
      log("Error loading audio source: $e");
    }
  }

  @override
  Widget build(BuildContext context) {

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
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: const [
                    //     Text("Picture", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                    //     Text("See More"),
                    //   ],
                    // ),
                    // const SizedBox(height: 14),
                    // SizedBox(
                    //   height: 200,
                    //   child: ListView.separated(
                    //     scrollDirection: Axis.horizontal,
                    //     separatorBuilder: (_, __) => const SizedBox(width: 12),
                    //     itemCount: singleImages.length,
                    //     itemBuilder:
                    //         (context, index) => ClipRRect(
                    //           borderRadius: BorderRadius.circular(20),
                    //           child: Container(
                    //             decoration: BoxDecoration(color: Colors.black),
                    //             width: 200,
                    //             child: Image.network(singleImages[index], fit: BoxFit.cover),
                    //           ),
                    //         ),
                    //   ),
                    // ),
                    // const SizedBox(height: 40),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: data.posts.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                  PostDetailsPage.route,
                                  extra: data.posts[index],
                                );
                              },
                              child: PostCard(
                                post: data.posts[index],
                                mediaItems: [],
                              ),
                            ),
                            PostActions(post: data.posts[index]),
                          ],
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
