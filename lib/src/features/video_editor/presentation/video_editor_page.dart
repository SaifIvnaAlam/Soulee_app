import 'dart:io';

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter/material.dart';
import 'package:video_editor/video_editor.dart';

class VideoEditorPage extends StatefulWidget {
  static const String route = 'video_editor_page';

  const VideoEditorPage({super.key, required this.videoFile});
  final File videoFile;

  @override
  State<VideoEditorPage> createState() => _VideoEditorPageState();
}

class _VideoEditorPageState extends State<VideoEditorPage> {
  final _exportingProgress = ValueNotifier<double>(0.0);
  final _isExporting = ValueNotifier<bool>(false);
  final double height = 60;

  late final VideoEditorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoEditorController.file(widget.videoFile, maxDuration: Duration(minutes: 10));
    _controller.initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    _exportingProgress.dispose();
    _isExporting.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<File?> exportTrimmedVideo(VideoEditorController controller, File originalFile) async {
    final start = controller.startTrim.inSeconds;
    final duration = controller.endTrim.inSeconds - start;

    final outputPath = '${originalFile.parent.path}/output_trimmed.mp4';

    final command = '-i "${originalFile.path}" -ss $start -t $duration -c copy "$outputPath"';

    final session = await FFmpegKit.execute(command);

    final returnCode = await session.getReturnCode();

    if (ReturnCode.isSuccess(returnCode)) {
      return File(outputPath);
    } else {
      debugPrint("FFmpeg failed with return code $returnCode");
      return null;
    }
  }

  Future<File?> extractVideoThumbnail(File videoFile) async {
    final outputPath = '${videoFile.parent.path}/thumbnail.jpg';

    final command = '-i "${videoFile.path}" -ss 00:00:01 -vframes 1 "$outputPath"';

    final session = await FFmpegKit.execute(command);
    final returnCode = await session.getReturnCode();

    if (ReturnCode.isSuccess(returnCode)) {
      return File(outputPath);
    } else {
      debugPrint("Failed to extract thumbnail: $returnCode");
      return null;
    }
  }

  void _exportVideo() async {
    _isExporting.value = true;

    final editedVideo = await exportTrimmedVideo(_controller, widget.videoFile);

    if (!mounted) return;

    if (editedVideo != null) {
      final thumbnail = await extractVideoThumbnail(editedVideo);

      if (!mounted) return;

      Navigator.pop(context, {'video': editedVideo, 'thumbnail': thumbnail});
    } else {
      _isExporting.value = false;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to export video')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body:
          _controller.initialized
              ? SafeArea(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        _topNavBar(),
                        Expanded(
                          child: DefaultTabController(
                            length: 2,
                            child: Column(
                              children: [
                                Expanded(
                                  child: TabBarView(
                                    physics: const NeverScrollableScrollPhysics(),
                                    children: [
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          CropGridViewer.preview(controller: _controller),
                                          AnimatedBuilder(
                                            animation: _controller.video,
                                            builder:
                                                (_, __) => Opacity(
                                                  opacity: _controller.isPlaying ? 0 : 1,
                                                  child: GestureDetector(
                                                    onTap: _controller.video.play,
                                                    child: Container(
                                                      width: 40,
                                                      height: 40,
                                                      decoration: const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: const Icon(Icons.play_arrow, color: Colors.black),
                                                    ),
                                                  ),
                                                ),
                                          ),
                                        ],
                                      ),
                                      CoverViewer(controller: _controller),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 200,
                                  margin: const EdgeInsets.only(top: 10),
                                  child: Column(
                                    children: [
                                      const TabBar(
                                        tabs: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Padding(padding: EdgeInsets.all(5), child: Icon(Icons.content_cut)),
                                              Text('Trim'),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Padding(padding: EdgeInsets.all(5), child: Icon(Icons.video_label)),
                                              Text('Cover'),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: TabBarView(
                                          children: [
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: _trimSlider(),
                                            ),
                                            _coverSelection(),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    ValueListenableBuilder(
                      valueListenable: _isExporting,
                      builder:
                          (_, bool exporting, __) =>
                              exporting
                                  ? Center(
                                    child: Card(
                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: ValueListenableBuilder(
                                          valueListenable: _exportingProgress,
                                          builder:
                                              (_, double value, __) => Text(
                                                "Exporting video ${(value * 100).ceil()}%",
                                                style: const TextStyle(fontSize: 16),
                                              ),
                                        ),
                                      ),
                                    ),
                                  )
                                  : const SizedBox.shrink(),
                    ),
                  ],
                ),
              )
              : const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _topNavBar() {
    return SafeArea(
      child: SizedBox(
        height: height,
        child: Row(
          children: [
            Expanded(
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.exit_to_app),
                tooltip: 'Leave editor',
              ),
            ),
            const VerticalDivider(endIndent: 22, indent: 22),
            Expanded(
              child: IconButton(
                onPressed: () => _controller.rotate90Degrees(RotateDirection.left),
                icon: const Icon(Icons.rotate_left),
                tooltip: 'Rotate left',
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: () => _controller.rotate90Degrees(RotateDirection.right),
                icon: const Icon(Icons.rotate_right),
                tooltip: 'Rotate right',
              ),
            ),
            const VerticalDivider(endIndent: 22, indent: 22),
            Expanded(
              child: IconButton(
                onPressed: _exportVideo, // Call our export function
                icon: const Icon(Icons.check),
                tooltip: 'Export video',
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _trimSlider() {
    return [
      AnimatedBuilder(
        animation: Listenable.merge([_controller, _controller.video]),
        builder: (_, __) {
          final duration = _controller.videoDuration.inSeconds;
          final pos = _controller.trimPosition * duration;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: height / 4),
            child: Row(
              children: [
                Text(formatter(Duration(seconds: pos.toInt()))),
                const Expanded(child: SizedBox()),
                Opacity(opacity: _controller.isTrimming ? 1 : 0, child: Text(formatter(_controller.trimmedDuration))),
              ],
            ),
          );
        },
      ),
      Container(
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.symmetric(vertical: height / 4),
        child: TrimSlider(
          controller: _controller,
          height: height,
          horizontalMargin: height / 4,
          child: TrimTimeline(controller: _controller, padding: const EdgeInsets.only(top: 10)),
        ),
      ),
    ];
  }

  String formatter(Duration duration) => [
    duration.inMinutes.remainder(60).toString().padLeft(2, '0'),
    duration.inSeconds.remainder(60).toString().padLeft(2, '0'),
  ].join(":");

  Widget _coverSelection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: height / 4),
      child: CoverSelection(controller: _controller, quantity: 8),
    );
  }
}
