// To capitalize
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile_dto.dart';

extension StringCasingExtension on String {
  String capitalize() => '${this[0].toUpperCase()}${substring(1)}';
}

// Enums

enum FieldType { text, dropdownQuality, dropdownStatus, place }

String getQualityLabel(Quality q) => q.name.capitalize();
String getStatusLabel(CurrentStatus s) => s.name.capitalize();

class EditableField {
  final String iconPath;
  final String label;
  final FieldType type;
  String? value; // for text, place
  Quality? quality;
  CurrentStatus? status;

  EditableField({
    required this.iconPath,
    required this.label,
    required this.type,
    this.value,
    this.quality,
    this.status,
  });
}
