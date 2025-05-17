import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static CollectionReference get users => FirebaseFirestore.instance.collection('users');
}
