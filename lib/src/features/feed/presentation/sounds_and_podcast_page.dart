import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/application/fetch_audios_cubit/fetch_audios_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';
import 'package:soulee/src/features/feed/presentation/components/feed_audio_player.dart';

class SoundsAndPodcastPage extends StatefulWidget {
  static String route = "sound_podcast_page";
  const SoundsAndPodcastPage({super.key});

  @override
  State<SoundsAndPodcastPage> createState() => _SoundsAndPodcastPageState();
}

class _SoundsAndPodcastPageState extends State<SoundsAndPodcastPage> {
  AudioModel? _selectedAudio;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Sounds and Podcast'),
      body: BlocConsumer<FetchAudiosCubit, FetchAudiosState>(
        listener: (context, state) {
          state.mapOrNull(
            loaded: (loadedState) {
              if (_selectedAudio == null && loadedState.audios.isNotEmpty) {
                setState(() {
                  _selectedAudio = loadedState.audios.first;
                });
              }
            },
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (audios) {
              return Column(
                children: [
                  _buildMainPlayer(),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: audios.length,
                      itemBuilder: (context, index) {
                        final audio = audios[index];
                        return _buildAudioTile(audio, isSelected: _selectedAudio?.id == audio.id);
                      },
                    ),
                  ),
                ],
              );
            },
            empty: () => const Center(child: Text("No audios have been posted yet.")),
            error: (message) => Center(child: Text(message)),
          );
        },
      ),
    );
  }

  Widget _buildMainPlayer() {
    if (_selectedAudio == null) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.28,
        width: double.infinity,
        decoration: BoxDecoration(color: AppColors.primaryColor.withValues(alpha: 0.8)),
        child: Center(child: Text('Select an audio to play', style: TextStyle(color: Colors.white))),
      );
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.28,
      width: double.infinity,
      decoration: const BoxDecoration(color: Colors.black87),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppImageViewer(
            _selectedAudio!.coverImageUrl,
            fit: BoxFit.cover,
            errorWidget: Container(color: Colors.grey.shade800),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withValues(alpha: 0.5), Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.center,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedAudio!.title,
                  style: TextStyle(color: Colors.white, fontSize: 22.sp, fontWeight: FontWeight.bold),
                ),
                Text(
                  'by ${_selectedAudio!.postedBy.name}',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14.sp),
                ),
                const SizedBox(height: 10),
                FeedAudioPlayer(key: ValueKey(_selectedAudio!.id), url: _selectedAudio!.audioUrl, isSmall: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioTile(AudioModel audio, {required bool isSelected}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAudio = audio;
        });
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor.withValues(alpha: 0.1) : AppColors.blue.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(width: 1, color: isSelected ? AppColors.primaryColor : Colors.grey),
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
                          Text(audio.title, style: AppTextStyles.appBarTitle.copyWith(fontSize: 14.sp)),
                          Text(
                            audio.description,
                            style: AppTextStyles.appBarTitle.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400),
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
                                style: AppTextStyles.appBarTitle.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: isSelected,
                      replacement: const Icon(Icons.play_arrow, color: Colors.grey),
                      child: Icon(Icons.volume_up, color: AppColors.primaryColor),
                    ),
                    // Expanded(
                    //   child: Column(
                    //     children: [
                    //       FeedAudioPlayer(url: audio.audioUrl, isSmall: true),
                    //       //TODO Reactions, Comments here
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
