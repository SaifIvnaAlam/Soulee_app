import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/presentation/components/feed_audio_player.dart';
import '../../application/fetch_audios_cubit/fetch_audios_cubit.dart';

class SoundsAndPodcast extends StatelessWidget {
  const SoundsAndPodcast({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchAudiosCubit, FetchAudiosState>(
      builder: (context, state) {
        // Use .when() to cleanly handle every possible state.
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const Center(child: CircularProgressIndicator()),
          loaded: (audios) {
            // If loaded, display the list of audio items.
            return ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: audios.length,
              itemBuilder: (context, index) {
                final audio = audios[index];
                return _buildAudioTile(audio);
              },
            );
          },
          empty: () => const Center(child: Text("No audios have been posted yet.")),
          error: (message) => Center(child: Text(message)),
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          spacing: 6,
          children: [
            CircleAvatar(
              backgroundImage:
                  audio.coverImageUrl != ''
                      ? CachedNetworkImageProvider(audio.coverImageUrl)
                      : AssetImage('assets/images/mediacontrol.png'),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('audio.title', style: AppTextStyles.appBarTitle.copyWith(fontSize: 14)),
                        Text(
                          'audio.title',
                          style: AppTextStyles.appBarTitle.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                        ),
                        SizedBox(height: 6),
                        Row(
                          spacing: 2,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundImage:
                                  audio.coverImageUrl != ''
                                      ? CachedNetworkImageProvider(audio.postedBy.imageUrl)
                                      : AssetImage(Assets.malePng),
                            ),
                            Text(
                              audio.postedBy.name,
                              style: AppTextStyles.appBarTitle.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        FeedAudioPlayer(url: audio.audioUrl, isSmall: true),
                        //TODO Reactions, Comments here
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
