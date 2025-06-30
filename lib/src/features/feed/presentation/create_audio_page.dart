import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/helpers/media_picker_helper.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_field.dart';
import 'package:soulee/src/core/utility/components/app_drop_down.dart';
import 'package:soulee/src/features/Profile/presentation/component/build_text_field.dart';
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
  String? selectedType;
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
  }

  final MediaPickerHelper _mediaPicker = MediaPickerHelper();
  File? _mediaFile;

  void _handlePickAudio() async {
    final file = await _mediaPicker.pickAudio();
    if (file != null) {
      setState(() {
        _mediaFile = file;
        audioNameTEC.text = file.path.split('/').last;
      });
    }
    // _validatePostContent();
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider coverImageProvider;
    if (_coverImage != null) {
      coverImageProvider = FileImage(_coverImage!);
    } else {
      coverImageProvider = const AssetImage('assets/images/mediacontrol.png');
    }

    return Scaffold(
      appBar: PostAppbar(
        title: 'AUDIO',
        // onTap: _canPost ? () => _publishPost(context) : null,
        // publishColor: _canPost ? AppColors.primaryColor : Colors.grey.shade400,
      ),
      body: SingleChildScrollView(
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
                    // color: AppColors.primaryColor.withValues(alpha: 0.33),
                    border: Border.all(width: 1, color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(image: coverImageProvider, fit: _coverImage != null ? BoxFit.cover : null),
                  ),
                ),
              ),
              AppTextField(controller: titleTEC, labelText: 'Title'),
              AppDropDown(
                value: selectedType,
                onChanged: (val) {
                  setState(() {
                    selectedType = val;
                  });
                },
                items:
                    AudioType.values.map<DropdownMenuItem<String>>((value) {
                      return DropdownMenuItem<String>(value: value.name, child: Text(value.name));
                    }).toList(),
              ),
              AppTextField(controller: artistTEC, labelText: 'Artist'),
              AppTextField(
                controller: audioNameTEC,
                labelText: 'Audio',
                onTap: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  _handlePickAudio();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
