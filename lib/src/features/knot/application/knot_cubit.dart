import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/knot/infrustructure/knot_repository.dart';

part 'knot_state.dart';
part 'knot_cubit.freezed.dart';

class KnotCubit extends Cubit<KnotState> {
  KnotCubit() : super(KnotState.initial());

  sendKnotRequest(Userx requestedUser) async {
    emit(KnotState.loading());
    final isSuccess = await KnotRepository().sendKnotRequest(requestedUser);
    if (isSuccess) {
      emit(KnotState.success());
    } else {
      emit(KnotState.error('Failed to send knot request.'));
    }
  }

  checkKnotRequest(String userId) async {
    emit(const KnotState.checkingKnot());
    try {
      // Prioritize checking for an incoming request.
      final hasIncoming = await KnotRepository().hasIncomingKnots(userId);
      if (hasIncoming) {
        emit(const KnotState.hasIncomingKnot());
        return; // IMPORTANT: Stop here if found.
      }

      // If no incoming, check for an outgoing request.
      final hasRequested = await KnotRepository().hasRequestedKnots(userId);
      if (hasRequested) {
        emit(const KnotState.hasRequestedKnot());
        return; // IMPORTANT: Stop here if found.
      }

      // If neither condition is met, the state is simply initial (ready to send).
      emit(const KnotState.initial());
    } catch (e) {
      emit(KnotState.error('Failed to check knot status: $e'));
    }
  }

  // checkKnotRequest(String userId) async {
  //   emit(KnotState.checkingKnot());
  //   final hasRequestedKnots = await KnotRepository().hasRequestedKnots(userId);
  //   if (hasRequestedKnots) emit(KnotState.hasRequestedKnot());

  //   final hasIncomingKnots = await KnotRepository().hasIncomingKnots(userId);
  //   if (hasIncomingKnots) emit(KnotState.hasIncomingKnot());
  // }
}

//tZx9qoLHengdJXehqzzP8gljtm62 alam
//8KbIpaYX8NeXhiBsgFE1EZw1cL73 avizit

//TODO
//code refactor to cubit
//notification
//knot accept/reject/cancel
