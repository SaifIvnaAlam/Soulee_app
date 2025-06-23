import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/components/primary_scaffold.dart';
import 'package:soulee/src/core/utility/components/top_label_textfield.dart';
import 'package:soulee/src/features/auth/application/sign_up_cubit/sign_up_cubit.dart';
import 'package:soulee/src/features/auth/domain/models/signup_dto.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/presentation/components/sign_in_sign_up_button.dart';
import 'package:soulee/src/features/auth/presentation/email_verification_page.dart';

class CreateProfilePage extends StatefulWidget {
  static const route = 'create_profile_page';
  String name;
  String email;
  String phoneNumber;
  String dob;
  String gender;
  String ownerName;
  String professional;
  String designation;
  UserType userType;

  CreateProfilePage({
    super.key,
    required this.dob,
    required this.email,
    required this.name,
    required this.phoneNumber,
    required this.gender,
    required this.ownerName,
    required this.professional,
    required this.designation,
    required this.userType,
  });

  @override
  State<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final _homeController = TextEditingController();
  final _currentAddressController = TextEditingController();
  final _setPasswordController = TextEditingController();
  final _rePasswordController = TextEditingController();

  //business
  final _regiNumberController = TextEditingController();

  //content creator
  final _categoryController = TextEditingController();
  final _teamCountController = TextEditingController();
  String? _selectedCreatorGender;
  DateTime? selectedDate;
  void _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  //professional
  final _companyController = TextEditingController();
  final _industryController = TextEditingController();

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
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return const Scaffold(body: Center(child: Text('Localization not available')));
    }
    log(widget.gender);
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
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.somethingWentWrong), backgroundColor: Colors.red));
          },
        );
      },
      child: PrimaryScaffold(
        appBarTitle: l10n.createAnAccount,
        body: Column(
          children: [
            SizedBox(height: 20),
            Stack(
              children: [
                CircleAvatar(
                  radius: 150 / 2,
                  backgroundColor: Colors.grey.shade100,
                  backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
                  child:
                      _imageFile == null
                          ? ClipRRect(
                            borderRadius: BorderRadius.circular(75), // same as radius
                            child: Image.asset(
                              widget.gender == 'Male'
                                  ? 'assets/icons/boy_placeholder.png'
                                  : "assets/icons/female_placeholder.png",
                            ),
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
                      child: const Icon(Icons.add, size: 16, color: Colors.white),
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
                    spacing: 16,
                    children: [
                      if (widget.userType == UserType.individual)
                        TopLabelTextField(
                          controller: _homeController,
                          hintText: l10n.enterYourHomeTown,
                          label: l10n.homeTown,
                        ),
                      if (widget.userType == UserType.business)
                        TopLabelTextField(
                          controller: _regiNumberController,
                          hintText: l10n.enterYourRegistrationNumber,
                          label: l10n.registrationNumber,
                        ),
                      if (widget.userType == UserType.contentCreator)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.dateOfBirth,
                              style: const TextStyle(
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                height: 1.60,
                                letterSpacing: -0.24,
                              ),
                            ),
                            const SizedBox(height: 5),
                            InkWell(
                              onTap: () => _selectDate(context),
                              child: Container(
                                height: 46,
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: const Color(0xFFEDF1F3)),
                                  boxShadow: const [
                                    BoxShadow(color: Color(0x3DE4E5E7), blurRadius: 2, offset: Offset(0, 1)),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      selectedDate != null
                                          ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                                          : l10n.selectYourBirthDate,
                                      style: TextStyle(
                                        color: selectedDate != null ? const Color(0xFF1A1C1E) : const Color(0xFF6C7278),
                                        fontSize: 14,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.calendar_today_outlined, color: Color(0xFF6C7278), size: 16),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (widget.userType != UserType.professional)
                        TopLabelTextField(
                          controller: _currentAddressController,
                          hintText: l10n.enterYourCurrentAddress,
                          label: l10n.currentAddress,
                        ),
                      if (widget.userType == UserType.contentCreator) ...[
                        TopLabelTextField(
                          controller: _categoryController,
                          hintText: l10n.enterCategory,
                          label: l10n.category,
                        ),
                        TopLabelTextField(
                          controller: _teamCountController,
                          hintText: l10n.enterTeamSize,
                          label: l10n.teamCount,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.gender,
                              style: const TextStyle(
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                height: 1.60,
                                letterSpacing: -0.24,
                              ),
                            ),
                            const SizedBox(height: 5),
                            DropdownButtonFormField(
                              value: _selectedCreatorGender,
                              hint: Text(l10n.selectGender),
                              items: [
                                DropdownMenuItem(value: 'Male', child: Text(l10n.male)),
                                DropdownMenuItem(value: 'Female', child: Text(l10n.female)),
                              ],
                              onChanged: (val) {
                                setState(() {
                                  _selectedCreatorGender = val;
                                });
                              },
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xFFEDF1F3)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(color: Color(0xFFEDF1F3)),
                                ),
                                contentPadding: EdgeInsets.symmetric(horizontal: 10),
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (widget.userType == UserType.professional) ...[
                        TopLabelTextField(
                          controller: _companyController,
                          hintText: l10n.enterYourCompany,
                          label: l10n.company,
                        ),
                        TopLabelTextField(
                          controller: _industryController,
                          hintText: l10n.enterYourIndustry,
                          label: l10n.industry,
                        ),
                      ],
                      TopLabelTextField(
                        controller: _setPasswordController,
                        hintText: '******',
                        label: l10n.password,
                        obscureText: true,
                      ),
                      TopLabelTextField(
                        controller: _rePasswordController,
                        hintText: '******',
                        label: l10n.rePassword,
                        obscureText: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Spacer(),
            SignInSignUpButton(
              onTap: () async {
                final hometownAddress = _homeController.text.trim();
                final currentAddress = _currentAddressController.text.trim();
                final regiNumber = _regiNumberController.text.trim();
                final category = _categoryController.text.trim();
                final foundingDate = selectedDate.toString();
                final teamCount = int.tryParse(_teamCountController.text.trim());
                final company = _companyController.text.trim();
                final industry = _industryController.text.trim();

                bool isInvalidForm() {
                  switch (widget.userType) {
                    case UserType.individual:
                      return hometownAddress.isEmpty || currentAddress.isEmpty;
                    case UserType.business:
                      return regiNumber.isEmpty || currentAddress.isEmpty;
                    case UserType.contentCreator:
                      return selectedDate == null || currentAddress.isEmpty || category.isEmpty || teamCount == null;
                    case UserType.professional:
                      return company.isEmpty || industry.isEmpty;
                  }
                }

                if (isInvalidForm()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.fillAllRequiredFields), behavior: SnackBarBehavior.floating),
                  );
                }

                final password = _setPasswordController.text.trim();
                final confirmPassword = _rePasswordController.text.trim();

                if (password.isEmpty || confirmPassword.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.passwordCannotBeEmpty)));
                  return;
                }

                if (password.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.passwordTooShort)));
                  return;
                }

                if (password != confirmPassword) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.passwordsDoNotMatch)));
                  return;
                }

                String deviceId = await _getFirebaseDeviceToken() ?? '';

                context.read<SignUpCubit>().signUp(
                  dto: SignupDto(
                    uuid: '',
                    refid: '',
                    isProfileCompleted: false,
                    isVerifed: false,
                    email: widget.email,
                    password: password,
                    dob: widget.dob,
                    gender: widget.gender,
                    name: widget.name,
                    phoneNumber: widget.phoneNumber,
                    imageUrl: _imageFile?.path,
                    deviceId: deviceId,
                    userType: widget.userType,
                    homeAddress: hometownAddress,
                    currentAddress: currentAddress,
                    ownerName: widget.ownerName,
                    regiNumber: regiNumber,
                    foundingDate: foundingDate,
                    category: category,
                    teamCount: teamCount,
                    creatorGender: _selectedCreatorGender,
                    availability: '',
                    designation: widget.designation,
                    professional: widget.professional,
                    company: company,
                    industry: industry,
                  ),
                );
              },
              text: l10n.signUp,
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
