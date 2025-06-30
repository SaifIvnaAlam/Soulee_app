import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';

class AudioPlayerWithDetails extends StatefulWidget {
  final String url;
  final bool isSmall;
  final String coverImage;
  final String tittle;
  final String artist;

  const AudioPlayerWithDetails({
    super.key,
    required this.url,
    this.isSmall = false,
    required this.coverImage,
    required this.tittle,
    required this.artist,
  });

  @override
  State<AudioPlayerWithDetails> createState() => _FeedAudioPlayerState();
}

class _FeedAudioPlayerState extends State<AudioPlayerWithDetails> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  late final StreamSubscription<PlayerState> _playerStateSubscription;

  @override
  void initState() {
    super.initState();
    _initAudioPlayer();

    // Listen to player state
    _playerStateSubscription = _audioPlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _audioPlayer.seek(Duration.zero);
        _audioPlayer.pause();
      }
    });
  }

  Future<void> _initAudioPlayer() async {
    try {
      await _audioPlayer.setUrl(widget.url);
    } catch (e) {
      print("Error loading audio source: $e");
    }
  }

  @override
  void dispose() {
    _playerStateSubscription.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      children: [
        StreamBuilder<PlayerState>(
          stream: _audioPlayer.playerStateStream,
          builder: (context, snapshot) {
            final playerState = snapshot.data;
            final processingState = playerState?.processingState;
            final isPlaying = playerState?.playing ?? false;

            if (processingState == ProcessingState.loading || processingState == ProcessingState.buffering) {
              return IconButton(
                icon: const CircularProgressIndicator(strokeWidth: 2),
                iconSize: widget.isSmall ? 22 : 30,
                onPressed: _audioPlayer.stop,
              );
            }

            return Stack(
              children: [
                CircleAvatar(
                  radius: 46,
                  backgroundImage:
                      widget.coverImage != ''
                          ? CachedNetworkImageProvider(widget.coverImage)
                          : AssetImage('assets/images/mediacontrol.png'),
                ),
                CircleAvatar(
                  radius: 46,
                  backgroundColor: Colors.black.withOpacity(0.25),
                  child: IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: widget.isSmall ? 22 : 30,
                    ),
                    onPressed: () {
                      if (isPlaying) {
                        _audioPlayer.pause();
                      } else {
                        _audioPlayer.play();
                      }
                    },
                  ),
                ),
              ],
            );
          },
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.tittle, style: AppTextStyles.appBarTitle.copyWith(fontSize: 16)),
              Text(widget.artist, style: AppTextStyles.appBarTitle.copyWith(fontSize: 12, fontWeight: FontWeight.w400)),
              Row(
                children: [
                  Expanded(
                    child: StreamBuilder<Duration?>(
                      stream: _audioPlayer.durationStream,
                      builder: (context, durationSnapshot) {
                        final duration = durationSnapshot.data ?? Duration.zero;
                        return StreamBuilder<Duration>(
                          stream: _audioPlayer.positionStream,
                          builder: (context, positionSnapshot) {
                            var position = positionSnapshot.data ?? Duration.zero;
                            if (position > duration) {
                              position = duration;
                            }
                            return Slider(
                              min: 0,
                              max: duration.inSeconds.toDouble(),
                              value: position.inSeconds.toDouble(),
                              onChanged: (value) {
                                _audioPlayer.seek(Duration(seconds: value.round()));
                              },
                              activeColor: AppColors.primaryColor,
                              inactiveColor: AppColors.primaryColor.withValues(alpha: 0.3),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  PostAction(svgIcon: Assets.noReactionSvg, count: ''),
                  const SizedBox(width: 8),
                  PostAction(svgIcon: Assets.commentIconSvg, count: ''),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
