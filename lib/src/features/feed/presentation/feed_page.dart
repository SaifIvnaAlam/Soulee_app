import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/features/feed/application/cubit/fetch_post_cubit.dart';
import 'package:soulee/src/features/models/media_model.dart';

import '../../feed/presentation/components/post_card.dart';

class MainFeed extends StatefulWidget {
  const MainFeed({super.key});

  @override
  State<MainFeed> createState() => _MainFeedState();
}

class _MainFeedState extends State<MainFeed> {
  @override
  void initState() {
    super.initState();
    context.read<FetchPostCubit>().fetchPost();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        child: BlocBuilder<FetchPostCubit, FetchPostState>(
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
                        itemCount: 20,
                        itemBuilder: (context, index) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                          ),
                          width: 200,
                          child: Center(
                            child: Text("$index", style: const TextStyle(color: Colors.white)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Sounds & Podcast", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                        Text("See More"),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 130,
                      decoration: BoxDecoration(
                        color: const Color(0xFFe5f4fc),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            minRadius: 45,
                            backgroundImage: AssetImage('assets/images/jane.png'),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    const Text("Jane Cooper",
                                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Text("Trending",
                                          style: TextStyle(color: Colors.white, fontSize: 10)),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child:
                                          const Text("Pop", style: TextStyle(color: Colors.red, fontSize: 10)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Text("Feeling lonely",
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                const Text("Nearby friends",
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400)),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    // Container(
                                    //   padding: const EdgeInsets.all(8),
                                    //   decoration: const BoxDecoration(
                                    //     color: Colors.red,
                                    //     shape: BoxShape.circle,
                                    //   ),
                                    //   child: const Icon(Icons.play_arrow, color: Colors.white, size: 24),
                                    // ),
                          
                                   
                                    const SizedBox(width: 12),
                                    Row(
                                      children: const [
                                        Icon(Icons.favorite_border, size: 20),
                                        SizedBox(width: 4),
                                        Text('1,356', style: TextStyle(fontSize: 12)),
                                        SizedBox(width: 12),
                                        Icon(Icons.chat_bubble_outline, size: 20),
                                        SizedBox(width: 4),
                                        Text('58', style: TextStyle(fontSize: 12)),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: data.posts.length,
                      itemBuilder: (context, index) {
                        final mediaItems = (data.posts[index].images ?? [])
                            .map((url) => MediaModel(
                                  url: url,
                                  mediaType: MediaType.image,
                                  aspectRatioValue: 1.0,
                                ))
                            .toList();
                        return PostCard(post: data.posts[index], mediaItems: mediaItems);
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
