import 'package:flutter_bloc/flutter_bloc.dart';

enum CallStatus { idle, ringing,answered, declined, ended, missed }

class CallCubit extends Cubit<CallStatus> {
  CallCubit() : super(CallStatus.idle);

  void callAnswered() => emit(CallStatus.answered);
  void callDeclined() { emit(CallStatus.declined); print('call declined emitted');}
  void callEnded()  { emit(CallStatus.ended); print('call ended emitted');}
  void callMissed() => emit(CallStatus.missed);
  void reset() => emit(CallStatus.idle);
}
