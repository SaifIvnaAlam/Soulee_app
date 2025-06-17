// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';

class IndividualUserExtraInfo extends StatelessWidget {
  const IndividualUserExtraInfo({Key? key, required this.indiProf}) : super(key: key);

  final IndividualProfile indiProf;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text("Individual Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
        const SizedBox(height: 4),
        _labelText(label: 'Nickname', text: indiProf.nickname ?? ''),
        _labelText(label: 'Bio', text: indiProf.bio ?? ''),
        _labelText(label: 'Gender', text: indiProf.gender),
        _labelText(label: 'College', text: indiProf.collegeName ?? ''),
        _labelText(label: 'Subject', text: indiProf.subject ?? ''),
        _labelText(label: 'Current Address', text: indiProf.currentAddress ?? ''),
        _labelText(label: 'Hometown', text: indiProf.hometown ?? ''),
        _labelText(label: 'Bio', text: indiProf.bio ?? ''),
      ],
    );
  }
}

Row _labelText({required String label, required String text}) {
  return Row(children: [Text('$label: ', style: TextStyle(color: Colors.black54)), Text(text)]);
}
