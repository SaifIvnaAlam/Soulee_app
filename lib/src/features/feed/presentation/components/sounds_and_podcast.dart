import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/presentation/components/audio_player_with_details.dart';
import 'package:soulee/src/features/feed/presentation/sounds_and_podcast_page.dart';
import '../../application/fetch_audios_cubit/fetch_audios_cubit.dart';

class SoundsAndPodcast extends StatelessWidget {
  const SoundsAndPodcast({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchAudiosCubit, FetchAudiosState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const SizedBox.shrink(),
          loaded: (audios) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Sounds and Podcast', style: AppTextStyles.appBarTitle.copyWith(fontSize: 16)),
                      TextButton(
                        onPressed: () {
                          context.pushNamed(SoundsAndPodcastPage.route);
                        },
                        child: Text('See More'),
                      ),
                    ],
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: audios.length >= 2 ? 2 : audios.length,
                    itemBuilder: (context, index) {
                      final audio = audios[index];
                      return _buildAudioTile(audio);
                    },
                  ),
                ],
              ),
            );
          },
          empty: () => const SizedBox.shrink(),
          error: (message) => const SizedBox.shrink(),
          // empty: () => const Center(child: Text("No audios have been posted yet.")),
          // error: (message) => Center(child: Text(message)),
        );
      },
    );
  }

  DecoratedBox _buildAudioTile(AudioModel audio) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(width: 1, color: Colors.grey),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: AudioPlayerWithDetails(
          url: audio.audioUrl,
          coverImage: audio.coverImageUrl,
          tittle: audio.title,
          artist: audio.artist,
        ),
      ),
    );
  }
}

// class SoundsAndPodcast extends StatelessWidget {
//   const SoundsAndPodcast({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => AudioPlayerCubit(),
//       child: BlocBuilder<FetchAudiosCubit, FetchAudiosState>(
//         builder: (context, state) {
//           return state.when(
//             initial: () => const SizedBox.shrink(),
//             loading: () => const SizedBox.shrink(),
//             loaded: (audios) {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text('Sounds and Podcast', style: AppTextStyles.appBarTitle.copyWith(fontSize: 16)),
//                         TextButton(
//                           onPressed: () {
//                             context.pushNamed(SoundsAndPodcastPage.route);
//                           },
//                           child: Text('See More'),
//                         ),
//                       ],
//                     ),
//                     ListView.builder(
//                       shrinkWrap: true,
//                       physics: NeverScrollableScrollPhysics(),
//                       itemCount: audios.length >= 2 ? 2 : audios.length,
//                       itemBuilder: (context, index) {
//                         final audio = audios[index];
//                         return _buildAudioTile(context, audio);
//                       },
//                     ),
//                   ],
//                 ),
//               );
//             },
//             empty: () => const SizedBox.shrink(),
//             error: (message) => const SizedBox.shrink(),
//             // empty: () => const Center(child: Text("No audios have been posted yet.")),
//             // error: (message) => Center(child: Text(message)),
//           );
//         },
//       ),
//     );
//   }

//   DecoratedBox _buildAudioTile(BuildContext context, AudioModel audio) {
//     return DecoratedBox(
//       decoration: BoxDecoration(
//         color: AppColors.blue.withValues(alpha: 0.1),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(width: 1, color: Colors.grey),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         child: Row(
//           spacing: 10,
//           children: [
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 CircleAvatar(
//                   radius: 46,
//                   backgroundImage:
//                       audio.coverImageUrl != ''
//                           ? CachedNetworkImageProvider(audio.coverImageUrl)
//                           : AssetImage('assets/images/mediacontrol.png'),
//                 ),

//                 BlocBuilder<AudioPlayerCubit, AudioPlayerState>(
//                   builder: (context, playerState) {
//                     // Use .map to safely determine the state for this specific tile.
//                     // This is the corrected way to check the state.
//                     final bool isLoading = playerState.map(
//                       initial: (_) => false,
//                       loading: (state) => state.audioId == audio.id,
//                       playing: (_) => false,
//                       paused: (_) => false,
//                     );
//                     final bool isPlaying = playerState.map(
//                       initial: (_) => false,
//                       loading: (_) => false,
//                       playing: (state) => state.audioId == audio.id,
//                       paused: (_) => false,
//                     );

//                     // Show a loader if this audio is loading
//                     if (isLoading) {
//                       return const CircularProgressIndicator(color: Colors.white);
//                     }

//                     return InkWell(
//                       borderRadius: BorderRadius.circular(99),
//                       onTap: () {
//                         if (isPlaying) {
//                           context.read<AudioPlayerCubit>().pause();
//                         } else {
//                           context.read<AudioPlayerCubit>().play(audio);
//                         }
//                       },
//                       child: CircleAvatar(
//                         radius: 46,
//                         backgroundColor: Colors.black.withOpacity(0.25),
//                         child: Icon(isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
                    // Text(audio.title, style: AppTextStyles.appBarTitle.copyWith(fontSize: 16)),
                    // Text(
                    //   audio.artist,
                    //   style: AppTextStyles.appBarTitle.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    // ),
//                     //
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
