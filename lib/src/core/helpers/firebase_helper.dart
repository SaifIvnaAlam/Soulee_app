import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static CollectionReference get users =>
      FirebaseFirestore.instance.collection('users');
  static CollectionReference get individualProfile =>
      FirebaseFirestore.instance.collection('individuals');
  static CollectionReference get businessProfile =>
      FirebaseFirestore.instance.collection('businesses');
  static CollectionReference get contentCreatorProfile =>
      FirebaseFirestore.instance.collection('contentCreators');
  static CollectionReference get professionalProfile =>
      FirebaseFirestore.instance.collection('professionals');
  static CollectionReference get posts =>
      FirebaseFirestore.instance.collection('posts');
  static CollectionReference get videos => FirebaseFirestore.instance.collection('videos');
}
