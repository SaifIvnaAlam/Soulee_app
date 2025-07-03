import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/helpers/media_picker_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/services/local_notification_service.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_extensions.dart';
import 'package:soulee/src/core/utility/app_local_audio_player.dart';
import 'package:soulee/src/core/utility/app_text_field.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/core/utility/components/app_drop_down.dart';
import 'package:soulee/src/features/feed/application/create_audio_cubit/create_audio_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/audio_model.dart';
import 'package:soulee/src/features/feed/presentation/components/post_appbar.dart';

class CreateAudioPage extends StatefulWidget {
  static const String route = 'create_audio_page';
  const CreateAudioPage({super.key});

  @override
  State<CreateAudioPage> createState() => _CreateAudioPageState();
}

class _CreateAudioPageState extends State<CreateAudioPage> {
  final titleTEC = TextEditingController();
  final artistTEC = TextEditingController();
  final audioNameTEC = TextEditingController();
  String? _selectedType;
  File? _coverImage;
  Future<void> _pickCoverImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    log('pickedFile: ${pickedFile}');

    if (pickedFile != null) {
      setState(() {
        _coverImage = File(pickedFile.path);
      });
    }

    log('cover image: ${_coverImage?.path}');
    _validatePostContent();
  }

  final MediaPickerHelper _mediaPicker = MediaPickerHelper();
  File? _audioFile;

  void _pickAudio() async {
    final file = await _mediaPicker.pickAudio();
    if (file != null) {
      setState(() {
        _audioFile = file;
        audioNameTEC.text = file.path.split('/').last;
      });
    }
    _validatePostContent();
  }

  bool _canPost = false;
  void _validatePostContent() {
    final hasTitle = titleTEC.text.trim().isNotEmpty;
    final hasArtist = artistTEC.text.trim().isNotEmpty;
    final hasAudioName = audioNameTEC.text.trim().isNotEmpty;
    final hasAudioType = _selectedType != null;
    final hasCoverImage = _coverImage != null;
    final hasMedia = _audioFile != null;

    final isValid = hasTitle && hasArtist && hasAudioName && hasAudioType && hasCoverImage && hasMedia;

    if (_canPost != isValid) {
      setState(() {
        _canPost = isValid;
      });
    }
  }

  void _publishAudio(BuildContext context) {
    context.read<CreateAudioCubit>().createAudio(
      title: titleTEC.text.trim(),
      artist: artistTEC.text.trim(),
      audioType: _selectedType ?? '',
      coverImageFile: _coverImage!,
      audioFile: _audioFile!,
    );
  }

  @override
  void initState() {
    super.initState();

    titleTEC.addListener(_validatePostContent);
    artistTEC.addListener(_validatePostContent);
    audioNameTEC.addListener(_validatePostContent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PostAppbar(
        title: 'AUDIO',
        onTap: _canPost ? () => _publishAudio(context) : null,
        publishColor: _canPost ? AppColors.primaryColor : Colors.grey.shade400,
      ),
      body: BlocListener<CreateAudioCubit, CreateAudioState>(
        listener: (context, state) {
          state.mapOrNull(
            uploading: (value) async {
              await LocalNotificationService().showNotification(
                notif: AppNotification(
                  id: 'uploading-${DateTime.now().millisecondsSinceEpoch}',
                  senderUid: 'self',
                  type: NotificationType.postPublished,
                  createdAt: DateTime.now(),
                  payload: NotificationPayload(title: 'Uploading Audio...', body: value.message),
                ),
              );
              if (mounted) context.pop();
            },
            // initial: (_) {},
            // loadding: (_) {
            //   showDialog(
            //     context: context,
            //     barrierDismissible: false,
            //     builder: (_) => const Center(child: CircularProgressIndicator()),
            //   );
            // },
            // success: (_) {
            //   context.pushReplacementNamed(NavWrapperPage.route);
            //   context.read<FetchAudiosCubit>().fetchAudios();
            // },
            // error: (_) {},
          );
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              spacing: 16,
              children: [
                InkWell(
                  onTap: _pickCoverImage,
                  child: Container(
                    height: 225,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:
                        _coverImage != null
                            ? Image.file(_coverImage!, fit: BoxFit.cover)
                            : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 14,
                              children: [
                                SvgPicture.asset(Assets.uploadImageSvg, height: 45),
                                Text('Select cover picture'),
                              ],
                            ),
                  ),
                ),
                AppTextField(controller: titleTEC, labelText: 'Title'),
                AppDropDown(
                  value: _selectedType,
                  hintText: 'Audio Type',
                  onChanged: (val) {
                    setState(() {
                      _selectedType = val;
                    });
                  },
                  items:
                      AudioType.values.map<DropdownMenuItem<String>>((value) {
                        return DropdownMenuItem<String>(
                          value: value.name,
                          child: Text(value.name.capitalFirstLetter()),
                        );
                      }).toList(),
                ),
                AppTextField(controller: artistTEC, labelText: 'Artist'),
                AppTextField(
                  controller: audioNameTEC,
                  labelText: 'Audio',
                  onTap: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                    _pickAudio();
                  },
                ),
                AppLocalAudioPlayer(file: _audioFile),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
