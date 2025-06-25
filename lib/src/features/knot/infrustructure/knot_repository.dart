import 'dart:developer';
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/knot/domain/knot_model.dart';
import 'package:uuid/uuid.dart';

class KnotRepository {
  Future<bool> sendKnotRequest(Userx requestedUser) async {
    try {
      final currentUser = await AuthRepository().getCurrentUserData();
      if (currentUser == null) return false;

      //requesting knot
      final knotId = const Uuid().v4();
      KnotModel requestKnot = KnotModel(
        id: knotId,
        userId: requestedUser.uuid,
        name: requestedUser.name,
        imageUrl: requestedUser.imageUrl,
      );

      final currentUserRef = FirebaseHelper.users
          .doc(currentUser.uuid)
          .collection('requestedKnots')
          .doc(requestedUser.uuid);

      await currentUserRef.set(requestKnot.toMap());

      //incoming knot
      KnotModel incomingKnot = KnotModel(
        id: knotId,
        userId: currentUser.uuid,
        name: currentUser.name,
        imageUrl: currentUser.imageUrl,
      );

      final requestedUserRef = FirebaseHelper.users
          .doc(requestedUser.uuid)
          .collection('incomingKnotRequests')
          .doc(currentUser.uuid);

      await requestedUserRef.set(incomingKnot.toMap());
      log('${currentUser.name} sent knot request to ${requestedUser.name}.');
      return true;
    } catch (e, stack) {
      log('Error sending knot request: $e', stackTrace: stack);
      return false;
    }
  }
}
