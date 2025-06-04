import 'dart:developer';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/Profile/presentation/components/build_dob_field.dart';
import 'package:soulee/src/features/Profile/presentation/components/build_gender_dropdown.dart';
import 'package:soulee/src/features/Profile/presentation/components/build_text_field.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';

import '../../auth/domain/models/user.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  static const route = "edit_profile_page";
  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  bool isEditingPersonal = false;
  bool isEditingWork = false;
  bool _isLoading = true;
  bool _isSaving = false;

  Userx? _currentUserData;
  IndividualProfile? _individualProfileData;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController collegeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  String _selectedGender = 'N/A';
  DateTime? _selectedDOB = DateTime.now();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<String> genderOptions = ['Male', 'Female', 'Other', 'Prefer not to say'];

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  @override
  void dispose() {
    nameController.dispose();
    bioController.dispose();
    phoneController.dispose();
    collegeController.dispose();
    locationController.dispose();
    super.dispose();
  }
String _currenUserImage = '';
  Future<void> _fetchUserData() async {
    setState(() => _isLoading = true);
    User? firebaseUser = _auth.currentUser;

    if (firebaseUser == null) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User not logged in.")));
      }
      return;
    }

    try {
      DocumentSnapshot userDoc = await _firestore.collection('users').doc(firebaseUser.uid).get();
      if (userDoc.exists) {
        _currentUserData = Userx.fromMap(userDoc.data() as Map<String, dynamic>);
        nameController.text = _currentUserData?.name ?? '';
        phoneController.text = _currentUserData?.phoneNumber ?? '';

        _currenUserImage = _currentUserData?.imageUrl ?? "";
      }

      if (_currentUserData != null && _currentUserData!.refid.isNotEmpty) {
        DocumentSnapshot profileDoc = await _firestore.collection('individuals').doc(_currentUserData!.refid).get();

        if (profileDoc.exists) {
          _individualProfileData = IndividualProfile.fromMap(profileDoc.data() as Map<String, dynamic>);

          bioController.text = _individualProfileData?.bio ?? '';
          collegeController.text = _individualProfileData?.collegeName ?? '';
          locationController.text = _individualProfileData?.currentAddress ?? '';

          String fetchedGender = _individualProfileData!.gender;
          if (genderOptions.contains(fetchedGender)) {
            _selectedGender = fetchedGender;
          } else {
            _selectedGender = 'Prefer not to say';
          }

          if (_individualProfileData!.dob.isNotEmpty) {
            try {
              _selectedDOB = DateFormat('yyyy-MM-dd').parse(_individualProfileData!.dob);
            } catch (e) {
              print("Error parsing DOB from Firestore: ${_individualProfileData!.dob}. Error: $e");
              _selectedDOB = null;
            }
          } else {
            _selectedDOB = null;
          }
        } else {
          print("Individual profile not found for refId: ${_currentUserData!.refid}. User can create one.");
          _individualProfileData = null;
          bioController.text = '';
          collegeController.text = '';
          locationController.text = '';
          _selectedGender = 'Prefer not to say';
          _selectedDOB = null;
        }
      } else {
        print("User data or refid is missing, cannot fetch individual profile.");
        _individualProfileData = null;
      }
    } catch (e) {
      print("Error fetching user data: $e");
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error fetching profile details: ${e.toString()}")));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _updateProfile() async {
    User? firebaseUser = _auth.currentUser;

    if (firebaseUser == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User not logged in.")));
      }
      return;
    }

    setState(() => _isSaving = true);

    try {
      String userAuthId = firebaseUser.uid;
      String individualProfileDocId = _currentUserData!.refid;

      WriteBatch batch = _firestore.batch();

      // Upload image if new one is picked
      String? imageUrl;
      if (_imageFile != null) {
        imageUrl = await _uploadImage(_imageFile!.path, userAuthId);
      }

      // Prepare user data update
      Map<String, dynamic> userxUpdateData = {
        'name': nameController.text.trim(),
        'phoneNumber': phoneController.text.trim(),
      };

      if (imageUrl != null && imageUrl.isNotEmpty) {
        userxUpdateData['imageUrl'] = imageUrl;
      }

      DocumentReference userDocRef = _firestore.collection('users').doc(userAuthId);
      batch.update(userDocRef, userxUpdateData);

      // Prepare individual profile data
      IndividualProfile profileToSave = IndividualProfile(
        refId: individualProfileDocId,
        bio: bioController.text.trim(),
        dob: _selectedDOB != null ? DateFormat('yyyy-MM-dd').format(_selectedDOB!) : "",
        gender: _selectedGender,
        currentAddress: locationController.text.trim(),
        collegeName: collegeController.text.trim(),
      );

      Map<String, dynamic> individualProfileMapForFirestore = profileToSave.toMap();
      DocumentReference profileDocRef = _firestore.collection('individuals').doc(individualProfileDocId);
      batch.set(profileDocRef, individualProfileMapForFirestore, SetOptions(merge: true));

      await batch.commit();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile updated successfully!")));

        setState(() {
          isEditingPersonal = false;
          isEditingWork = false;

          _currentUserData = _currentUserData!.copyWith(
            name: nameController.text.trim(),
            phoneNumber: phoneController.text.trim(),
            imageUrl: imageUrl ?? _currentUserData!.imageUrl,
            isProfileCompleted: true,
          );

          _individualProfileData = profileToSave;
          if (imageUrl != null) {
            _currenUserImage = imageUrl;
            _imageFile = null; // Clear after upload
          }
        });
      }
    } catch (e) {
      print("Error updating profile: $e");
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Failed to update profile: ${e.toString()}")));
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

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

  Future<String> _uploadImage(String? imagePath, String uid) async {
    String imageUrl = "";
    if (imagePath != null) {
      final storageRef = FirebaseStorage.instance.ref().child('profile_images/$uid.jpg');
      await storageRef.putFile(File(imagePath));
      imageUrl = await storageRef.getDownloadURL();
    }
    return imageUrl;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.primaryColor)));
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_ios_new, color: AppColors.primaryColor),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Personal Information", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                 
                  IconButton(
                    onPressed: () => setState(() => isEditingPersonal = !isEditingPersonal),
                    icon: Icon(isEditingPersonal ? Icons.check : Icons.edit, color: AppColors.primaryColor),
                  ),
                ],
              ),
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 75,
                    backgroundColor: Colors.grey.shade100,
                    backgroundImage:
                        _imageFile != null
                            ? FileImage(_imageFile!) as ImageProvider
                            : (_currenUserImage.isNotEmpty ? NetworkImage(_currenUserImage) : null),
                    child:
                        (_imageFile == null && _currenUserImage.isEmpty)
                            ? ClipRRect(
                              borderRadius: BorderRadius.circular(75),
                              child: Image.asset(
                                'assets/icons/default_user.png',
                                fit: BoxFit.cover,
                                width: 150,
                                height: 150,
                              ),
                            )
                            : null,
                  ),
                ),
              ),

            
              BuildTextField(label: "Name", controller: nameController, readOnly: !isEditingPersonal),
              // The "Bio" field now correctly uses bioController, which is mapped to IndividualProfile.bio
              BuildTextField(label: "Bio", controller: bioController, readOnly: !isEditingPersonal),
              BuildDobField(
                isEditingPersonal: isEditingPersonal,
                initialDate: _selectedDOB,
                onDateChanged: (date) {
                  if (isEditingPersonal) {
                    setState(() => _selectedDOB = date);
                  }
                },
              ),
              BuildGenderDropdown(
                isEditingPersonal: isEditingPersonal,
                selectedGender: _selectedGender,
                onGenderChanged: (value) {
                  if (isEditingPersonal && value != null) {
                    setState(() => _selectedGender = value);
                  }
                },
              ),
              BuildTextField(
                icon: Icons.phone_outlined,
                label: "Phone",
                controller: phoneController,
                readOnly: !isEditingPersonal,
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Work & Education", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    onPressed: () => setState(() => isEditingWork = !isEditingWork),
                    icon: Icon(isEditingWork ? Icons.check : Icons.edit, color: AppColors.primaryColor),
                  ),
                ],
              ),
              BuildTextField(label: "College Name", controller: collegeController, readOnly: !isEditingWork),
              BuildTextField(label: "Location", controller: locationController, readOnly: !isEditingWork),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (_isSaving || (!isEditingPersonal && !isEditingWork)) ? null : _updateProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child:
                      _isSaving
                          ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(color: AppColors.white, strokeWidth: 2),
                          )
                          : Text("Update", style: AppTextStyles.buttonText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
