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
    return Container(
      color: Colors.white,
      child: BlocBuilder<FetchPostCubit, FetchPostState>(
        builder: (context, state) {
          return state.map(
            loading: (_) {
              return Center(child: CircularProgressIndicator());
            },
            loaded: (data) {
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Picture", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                          Text("See More"),
                        ],
                      ),
                      SizedBox(height: 14),
                      SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (context, index) => const SizedBox(width: 12), // spacing between items
                          itemCount: 20,
                          itemBuilder: (context, index) {
                            return Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.black),
                              height: 100,
                              width: 200,
                              child: Center(child: Text("$index", style: TextStyle(color: Colors.white))),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Sounds & Podcast", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                          Text("See More"),
                        ],
                      ),
                      SizedBox(height: 20),
                      Container(
                        height: 130,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFe5f4fc),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CircleAvatar(minRadius: 45),
                              SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Feeling lonely", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                  Text("Nearby friends", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 40),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: data.posts.length,
                        itemBuilder: (context, index) {
                          final mediaItems =
                              (data.posts[index].images ?? [])
                                  .map(
                                    (imageUrl) =>
                                        MediaModel(url: imageUrl, mediaType: MediaType.image, aspectRatioValue: 1.0),
                                  )
                                  .toList();
                          return Column(children: [PostCard(post: data.posts[index], mediaItems: mediaItems)]);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
            error: (_) {
              return Center(child: Text("Something went wrong"));
            },
          );
        },
      ),
    );
  }
}
