class IndividualProfile {
  final String refid;
  final String dob;
  final String gender;
  final String currentAddress;

  IndividualProfile({
    required this.refid,
    required this.dob,
    required this.gender,
    required this.currentAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'refid': refid,
      'dob': dob,
      'gender': gender,
      'currentAddress': currentAddress,
    };
  }

  factory IndividualProfile.fromMap(Map<String, dynamic> map) {
    return IndividualProfile(
      refid: map['refid'],
      dob: map['dob'],
      gender: map['gender'],
      currentAddress: map['currentAddress'],
    );
  }
}
