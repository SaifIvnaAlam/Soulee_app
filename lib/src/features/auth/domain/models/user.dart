// ignore_for_file: public_member_api_docs, sort_constructors_first

class Userx {
  final String uuid;
  final String name;
  final String email;
  // final String dob;
  // final String gender;
  final UserType userType;
  final String deviceId;
  final bool isVerifed;
  final bool isProfileCompleted;
  final String imageUrl;
  final String? phoneNumber;

  Userx({
    this.phoneNumber,
    required this.uuid,
    required this.name,
    required this.email,
    // required this.dob,
    // this.gender = '',
    required this.userType,
    required this.deviceId,
    required this.isVerifed,
    required this.isProfileCompleted,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'phoneNumber': phoneNumber,
      'uuid': uuid,
      'name': name,
      'email': email,
      // 'dob': dob,
      // 'gender': gender,
      'userType': userType.name,
      'deviceId': deviceId,
      'isVerifed': isVerifed,
      'isProfileCompleted': isProfileCompleted,
      'imageUrl': imageUrl,
    };
  }

  factory Userx.fromMap(Map<String, dynamic> map) {
    return Userx(
      phoneNumber: map['phoneNumber'],
      imageUrl: map["imageUrl"],
      isVerifed: map['isVerifed'],
      isProfileCompleted: map['isProfileCompleted'],
      deviceId: map['deviceId'],
      uuid: map['uuid'],
      name: map['name'],
      email: map['email'],
      // dob: map['dob'],
      // gender: map['gender'] ?? 'Male',
      userType: UserType.values.firstWhere(
        (e) => e.name == map['userType'],
        orElse: () => UserType.individual,
      ),
    );
  }
}

enum UserType { individual, business, contentCreator, professional }

extension UserTypeExtension on UserType {
  String get displayName {
    switch (this) {
      case UserType.individual:
        return 'Individual';
      case UserType.business:
        return 'Business';
      case UserType.contentCreator:
        return 'Content Creator';
      case UserType.professional:
        return 'Professional';
    }
  }
}
