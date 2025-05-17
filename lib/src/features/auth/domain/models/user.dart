// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Userx {
  String uuid;
  String name;
  String email;
  String dob;
  Userx({required this.uuid, required this.name, required this.email, required this.dob});

  Userx copyWith({String? uuid, String? name, String? email, String? dob}) {
    return Userx(uuid: uuid ?? this.uuid, name: name ?? this.name, email: email ?? this.email, dob: dob ?? this.dob);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uuid': uuid, 'name': name, 'email': email, 'dob': dob};
  }

  factory Userx.fromMap(Map<String, dynamic> map) {
    return Userx(
      uuid: map['uuid'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      dob: map['dob'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Userx.fromJson(String source) => Userx.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Userx(uuid: $uuid, name: $name, email: $email, dob: $dob)';
  }

  @override
  bool operator ==(covariant Userx other) {
    if (identical(this, other)) return true;

    return other.uuid == uuid && other.name == name && other.email == email && other.dob == dob;
  }

  @override
  int get hashCode {
    return uuid.hashCode ^ name.hashCode ^ email.hashCode ^ dob.hashCode;
  }
}
