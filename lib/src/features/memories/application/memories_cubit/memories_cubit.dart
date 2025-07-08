import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'memories_state.dart';
part 'memories_cubit.freezed.dart';

class MemoriesCubit extends Cubit<MemoriesState> {
  MemoriesCubit() : super(MemoriesState.initial());
}
