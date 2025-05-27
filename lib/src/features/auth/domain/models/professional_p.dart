class ProfessionalProfile {
  final String refid;
  final String professional;
  final String designation;
  final String company;
  final String industry;
  final String availability;

  ProfessionalProfile({
    required this.refid,
    required this.professional,
    required this.designation,
    required this.company,
    required this.industry,
    required this.availability,
  });

  Map<String, dynamic> toMap() {
    return {
      'refid': refid,
      'professional': professional,
      'designation': designation,
      'company': company,
      'industry': industry,
      'availability': availability,
    };
  }

  factory ProfessionalProfile.fromMap(Map<String, dynamic> map, String id) {
    return ProfessionalProfile(
      refid: map['refid'],
      professional: map['professional'],
      designation: map['designation'],
      company: map['company'],
      industry: map['industry'],
      availability: map['availability'],
    );
  }
}
