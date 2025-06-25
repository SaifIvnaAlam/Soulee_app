part of 'knot_cubit.dart';

@freezed
class KnotState with _$KnotState {
  const factory KnotState.initial() = _Initial;
  const factory KnotState.loading() = _Loading;
  const factory KnotState.success() = _Success;
  const factory KnotState.error(String message) = _Error;
}
