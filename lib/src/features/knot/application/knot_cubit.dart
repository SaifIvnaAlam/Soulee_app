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
}

//tZx9qoLHengdJXehqzzP8gljtm62 alam
//8KbIpaYX8NeXhiBsgFE1EZw1cL73 avizit
