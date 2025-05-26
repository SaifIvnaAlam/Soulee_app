import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/core/utility/components/primary_scaffold.dart';
import 'package:soulee/src/core/utility/components/top_label_textfield.dart';
import 'package:soulee/src/features/auth/application/sign_up_cubit/sign_up_cubit.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/presentation/components/sign_up_button.dart';
import 'package:soulee/src/features/auth/presentation/create_profile.dart';
import 'package:soulee/src/features/auth/presentation/email_verification_page.dart';
import 'sign_in_page.dart';

class SignUpPage extends StatefulWidget {
  final UserType userType;
  const SignUpPage({super.key, required this.userType});
  static const String route = 'sign_up_page';
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _selectedGender;
  DateTime? selectedDate;
  final _professionalController = TextEditingController();
  final _designationController = TextEditingController();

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

  @override
  Widget build(BuildContext context) {
    return PrimaryScaffold(
      body: SafeArea(
        child: Column(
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
                  Text(
                    widget.userType.displayName,
                    style: AppTextStyles.appBarTitle,
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      const SizedBox(height: 32),
                      TopLabelTextField(
                        controller: _nameController,
                        label:
                            widget.userType == UserType.business
                                ? 'Business Name'
                                : widget.userType == UserType.contentCreator
                                ? 'OTT Name'
                                : 'Name',
                        hintText: 'Enter your full name',
                      ),
                      if (widget.userType == UserType.business ||
                          widget.userType == UserType.contentCreator)
                        TopLabelTextField(
                          controller: _ownerNameController,
                          label:
                              widget.userType == UserType.business
                                  ? 'Owner Name'
                                  : 'Founder Name',
                          hintText: 'Owner Name',
                          keyboardType: TextInputType.emailAddress,
                        ),
                      if (widget.userType == UserType.professional) ...[
                        TopLabelTextField(
                          controller: _professionalController,
                          label: 'Professional',
                          hintText: 'Enter your profession',
                        ),
                        TopLabelTextField(
                          controller: _designationController,
                          label: 'Designation',
                          hintText: 'Enter your designation',
                        ),
                      ],
                      TopLabelTextField(
                        controller: _emailController,
                        label: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      TopLabelTextField(
                        controller: _phoneController,
                        label: 'Phone Number',
                        hintText: '01711122233',
                        keyboardType: TextInputType.emailAddress,
                      ),

                      if (widget.userType == UserType.individual) ...[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gender',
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
                              value: _selectedGender,
                              hint: Text('Select Gender'),
                              items:
                                  ['Male', 'Female'].map((String items) {
                                    return DropdownMenuItem(
                                      value: items,
                                      child: Text(items),
                                    );
                                  }).toList(),
                              onChanged: (val) {
                                setState(() {
                                  _selectedGender = val;
                                });
                              },
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: Color(0xFFEDF1F3),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: Color(0xFFEDF1F3),
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date of Birth',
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
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFEDF1F3),
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x3DE4E5E7),
                                      blurRadius: 2,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      selectedDate != null
                                          ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                                          : 'Select your birth date',

                                      style: TextStyle(
                                        color:
                                            selectedDate != null
                                                ? const Color(0xFF1A1C1E)
                                                : const Color(0xFF6C7278),
                                        fontSize: 14,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    const Spacer(),
                                    const Icon(
                                      Icons.calendar_today_outlined,
                                      color: Color(0xFF6C7278),
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            // Spacer(),
            RoundedMaterialButton(
              text: "Next",
              onTap: () {
                final email = _emailController.text.trim();
                final phoneNo = _phoneController.text.trim();
                final name = _nameController.text.trim();
                final dob = selectedDate;
                final gender = _selectedGender;
                final ownerName = _ownerNameController.text.trim();
                final professional = _professionalController.text.trim();
                final designation = _designationController.text.trim();

                final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

                bool isInvalidForm() {
                  switch (widget.userType) {
                    case UserType.individual:
                      return email.isEmpty ||
                          name.isEmpty ||
                          dob == null ||
                          gender == null;
                    case UserType.business:
                    case UserType.contentCreator:
                      return email.isEmpty || name.isEmpty || ownerName.isEmpty;
                    case UserType.professional:
                      return email.isEmpty ||
                          name.isEmpty ||
                          professional.isEmpty ||
                          designation.isEmpty;
                  }
                }

                if (isInvalidForm()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill in all required fields.'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                } else if (!emailRegex.hasMatch(email)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a valid email address.'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                } else {
                  context.pushNamed(
                    CreateProfilePage.route,
                    extra: (
                      name: name,
                      email: email,
                      phoneNumber: phoneNo,
                      dob: dob.toString(),
                      gender: gender.toString(),
                      ownerName: ownerName,
                      professional: professional,
                      designation: designation,
                      userType: widget.userType,
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: 16),
            _buildLoginRedirect(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: Color(0xFFFF675C),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: const Icon(Icons.navigate_before, color: Colors.white, size: 18),
        onPressed: () => context.pop(),
      ),
    );
  }

  Widget _buildTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sign up',
          style: TextStyle(
            color: Color(0xFF1A1C1E),
            fontSize: 32,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            height: 1.30,
            letterSpacing: -0.64,
          ),
        ),
        Text(
          'Create an account to continue!',
          style: TextStyle(
            color: Color(0xFF6C7278),
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            height: 1.40,
            letterSpacing: -0.12,
          ),
        ),
      ],
    );
  }

  // Widget _buildDatePicker(BuildContext context, DateTime? selectedDate) {
  Widget _buildVisibilityToggle(bool obscure, bool isConfirm) {
    return IconButton(
      icon: Icon(
        obscure ? Icons.visibility_off : Icons.visibility,
        color: const Color(0xFF6C7278),
        size: 16,
      ),
      onPressed: () {},
    );
  }

  Widget _buildLoginRedirect(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Already have an account? ',
          style: TextStyle(
            color: Color(0xFF6C7278),
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
          ),
        ),
        GestureDetector(
          onTap: () {
            context.pushReplacementNamed(SigninPage.route);
          },
          child: const Text(
            'Login',
            style: TextStyle(
              color: Color(0xFFFF675C),
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
