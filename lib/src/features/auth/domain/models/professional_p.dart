class ProfessionalProfile {
  final String id;
  final String professional;
  final String designation;
  final String company;
  final String industry;
  final String availability;

  ProfessionalProfile({
    required this.id,
    required this.professional,
    required this.designation,
    required this.company,
    required this.industry,
    required this.availability,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'professional': professional,
      'designation': designation,
      'company': company,
      'industry': industry,
      'availability': availability,
    };
  }

  factory ProfessionalProfile.fromMap(Map<String, dynamic> map, String id) {
    return ProfessionalProfile(
      id: map['id'],
      professional: map['professional'],
      designation: map['designation'],
      company: map['company'],
      industry: map['industry'],
      availability: map['availability'],
    );
  }
}
