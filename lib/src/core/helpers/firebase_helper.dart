import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static CollectionReference get users =>
      FirebaseFirestore.instance.collection('users');
  static CollectionReference get individualProfile =>
      FirebaseFirestore.instance.collection('individual_profile');
  static CollectionReference get businessProfile =>
      FirebaseFirestore.instance.collection('business_profile');
  static CollectionReference get contentCreatorProfile =>
      FirebaseFirestore.instance.collection('content_creator_profile');
  static CollectionReference get professionalProfile =>
      FirebaseFirestore.instance.collection('professional_profile');
  static CollectionReference get posts =>
      FirebaseFirestore.instance.collection('posts');
}
