import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'knot_state.dart';
part 'knot_cubit.freezed.dart';

class KnotCubit extends Cubit<KnotState> {
  KnotCubit() : super(KnotState.initial());
}
