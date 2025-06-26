part of 'knot_cubit.dart';

@freezed
class KnotState with _$KnotState {
  const factory KnotState.initial() = _Initial;
  const factory KnotState.loading() = _Loading;
  const factory KnotState.success() = _Success;
  const factory KnotState.rejected() = _Rejected;
  const factory KnotState.accepeted() = _Accepeted;
  const factory KnotState.checkingKnot() = _CheckingKnots;
  const factory KnotState.hasRequestedKnot() = _HasRequestedKnots;
  const factory KnotState.hasIncomingKnot() = _HasIncomingKnots;
  const factory KnotState.error(String message) = _Error;
}
