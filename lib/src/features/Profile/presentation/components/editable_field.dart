// To capitalize
extension StringCasingExtension on String {
  String capitalize() => '${this[0].toUpperCase()}${substring(1)}';
}

// Enums
enum Quality { excellent, good, average, poor }

enum CurrentStatus { studying, working }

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
