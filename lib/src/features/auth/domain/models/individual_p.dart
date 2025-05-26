class IndividualProfile {
  final String id;
  final String dob;
  final String gender;
  final String currentAddress;

  IndividualProfile({
    required this.id,
    required this.dob,
    required this.gender,
    required this.currentAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'dob': dob,
      'gender': gender,
      'currentAddress': currentAddress,
    };
  }

  factory IndividualProfile.fromMap(Map<String, dynamic> map) {
    return IndividualProfile(
      id: map['id'],
      dob: map['dob'],
      gender: map['gender'],
      currentAddress: map['currentAddress'],
    );
  }
}
