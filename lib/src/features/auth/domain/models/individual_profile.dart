class IndividualProfile {
  final String refId;
  final String? bio;
  final String dob;
  final String gender;
  final String currentAddress;
  final String? collegeName;

  IndividualProfile({
    required this.refId,
    this.bio,
    required this.dob,
    required this.gender,
    required this.currentAddress,
    this.collegeName,
  });

  Map<String, dynamic> toMap() {
    return {
      'refId': refId,
      'bio': bio,
      'dob': dob,
      'gender': gender,
      'currentAddress': currentAddress,
      'collegeName': collegeName,
    };
  }

  factory IndividualProfile.fromMap(Map<String, dynamic> map) {
    return IndividualProfile(
      refId: map['refId'],
      bio: map['bio'],
      dob: map['dob'],
      gender: map['gender'],
      currentAddress: map['currentAddress'],
      collegeName: map['collegeName'],
    );
  }
}
