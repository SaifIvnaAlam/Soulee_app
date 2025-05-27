class BusinessProfile {
  final String refId;
  final String ownerName;
  final String regiNumber;
  final String currentAddress;

  BusinessProfile({
    required this.refId,
    required this.ownerName,
    required this.regiNumber,
    required this.currentAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'refId': refId,
      'ownerName': ownerName,
      'regiNumber': regiNumber,
      'currentAddress': currentAddress,
    };
  }

  factory BusinessProfile.fromMap(Map<String, dynamic> map) {
    return BusinessProfile(
      refId: map['refId'],
      ownerName: map['ownerName'],
      regiNumber: map['regiNumber'],
      currentAddress: map['currentAddress'],
    );
  }
}
