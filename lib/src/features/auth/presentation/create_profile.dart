import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/core/utility/components/primary_scaffold.dart';
import 'package:soulee/src/core/utility/components/top_label_textfield.dart';
import 'package:soulee/src/features/auth/application/sign_up_cubit/sign_up_cubit.dart';
import 'package:soulee/src/features/auth/presentation/components/sign_up_button.dart';
import 'package:soulee/src/features/auth/presentation/email_verification_page.dart';

class CreateProfilePage extends StatefulWidget {
  static const route = 'create_profile_page';
  String name;
  String email;
  String phoneNumber;
  String dob;
  String gender;

  CreateProfilePage({
    super.key,
    required this.dob,
    required this.email,
    required this.name,
    required this.phoneNumber,
    required this.gender,
  });

  @override
  State<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _homeController = TextEditingController();

  final TextEditingController _currentAddressController =
      TextEditingController();

  final TextEditingController _setPasswordController = TextEditingController();

  final TextEditingController _rePasswordController = TextEditingController();

  File? _imageFile;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<String?> _getFirebaseDeviceToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission for iOS
    await messaging.requestPermission();

    // Get the token
    String? token = await messaging.getToken();
    return token;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        state.map(
          intial: (_) {},
          loading: (_) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const Center(child: CircularProgressIndicator()),
            );
          },
          sucess: (_) {
            context.pushReplacementNamed(EmailVerificationPage.route);
          },
          error: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Something went wrong"),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      },
      child: PrimaryScaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pop();
                    },
                    child: SvgPicture.asset(
                      Assets.arrowBackLeftSvg,
                      height: 25,
                    ),
                  ),
                  SizedBox(width: 15),
                  Text("Create Profile", style: AppTextStyles.appBarTitle),
                ],
              ),
            ),
            SizedBox(height: 20),
            Stack(
              children: [
                CircleAvatar(
                  radius: 150 / 2,
                  backgroundColor: Colors.grey.shade100,
                  backgroundImage:
                      _imageFile != null ? FileImage(_imageFile!) : null,
                  child:
                      _imageFile == null
                          ? Icon(
                            Icons.person,
                            size: 150 * 0.5,
                            color: Colors.grey.shade400,
                          )
                          : null,
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: 150 * 0.25,
                      height: 150 * 0.25,
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Center(child: ProfileAvatarWithAddButton()),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TopLabelTextField(
                        controller: _homeController,
                        hintText: 'Enter your home town',
                        label: 'Home town',
                      ),
                      SizedBox(height: 16),
                      TopLabelTextField(
                        controller: _currentAddressController,
                        hintText: 'Enter your Current Address...',
                        label: 'Current Address',
                      ),
                      SizedBox(height: 16),
                      TopLabelTextField(
                        controller: _setPasswordController,
                        hintText: '******',
                        label: 'Set Password',
                        obscureText: true,
                      ),
                      SizedBox(height: 16),
                      TopLabelTextField(
                        controller: _rePasswordController,
                        hintText: '******',
                        label: 'Re Password',
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Spacer(),
            RoundedMaterialButton(
              onTap: () async {
                final password = _setPasswordController.text.trim();
                final confirmPassword = _rePasswordController.text.trim();

                if (password.isEmpty || confirmPassword.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Password fields cannot be empty'),
                    ),
                  );
                  return;
                }

                if (password.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Password must be at least 6 characters long',
                      ),
                    ),
                  );
                  return;
                }

                if (password != confirmPassword) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Passwords do not match')),
                  );
                  return;
                }

                String deviceId = await _getFirebaseDeviceToken() ?? '';

                context.read<SignUpCubit>().signUp(
                  email: widget.email,
                  password: password,
                  dob: widget.dob,
                  gender: widget.gender,
                  name: widget.name,
                  phoneNumber: widget.phoneNumber,
                  imageFile: _imageFile,
                  deviceId: deviceId,
                );
              },
              text: "Sign up",
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
