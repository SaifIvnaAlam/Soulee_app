class BusinessProfile {
  final String id;
  final String ownerName;
  final String regiNumber;
  final String currentAddress;

  BusinessProfile({
    required this.id,
    required this.ownerName,
    required this.regiNumber,
    required this.currentAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ownerName': ownerName,
      'regiNumber': regiNumber,
      'currentAddress': currentAddress,
    };
  }

  factory BusinessProfile.fromMap(Map<String, dynamic> map) {
    return BusinessProfile(
      id: map['id'],
      ownerName: map['ownerName'],
      regiNumber: map['regiNumber'],
      currentAddress: map['currentAddress'],
    );
  }
}
