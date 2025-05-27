class BusinessProfile {
  final String refid;
  final String ownerName;
  final String regiNumber;
  final String currentAddress;

  BusinessProfile({
    required this.refid,
    required this.ownerName,
    required this.regiNumber,
    required this.currentAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'refid': refid,
      'ownerName': ownerName,
      'regiNumber': regiNumber,
      'currentAddress': currentAddress,
    };
  }

  factory BusinessProfile.fromMap(Map<String, dynamic> map) {
    return BusinessProfile(
      refid: map['refid'],
      ownerName: map['ownerName'],
      regiNumber: map['regiNumber'],
      currentAddress: map['currentAddress'],
    );
  }
}
