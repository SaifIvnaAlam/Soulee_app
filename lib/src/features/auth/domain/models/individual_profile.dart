class IndividualProfile {
  final String refId;
  final String dob;
  final String gender;
  final String currentAddress;

  IndividualProfile({
    required this.refId,
    required this.dob,
    required this.gender,
    required this.currentAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'refId': refId,
      'dob': dob,
      'gender': gender,
      'currentAddress': currentAddress,
    };
  }

  factory IndividualProfile.fromMap(Map<String, dynamic> map) {
    return IndividualProfile(
      refId: map['refId'],
      dob: map['dob'],
      gender: map['gender'],
      currentAddress: map['currentAddress'],
    );
  }
}
