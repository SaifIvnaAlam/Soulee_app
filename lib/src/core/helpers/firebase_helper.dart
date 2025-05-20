import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static CollectionReference get users => FirebaseFirestore.instance.collection('users');
  static CollectionReference get posts => FirebaseFirestore.instance.collection('dummy_posts');

}
