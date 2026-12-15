import 'package:bloc_tutorial/bloc/switch/switch_event.dart';
import 'package:bloc_tutorial/bloc/switch/switch_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//- SwitchEvent: BLoC kis type ke events receive karega.
//- SwitchState: BLoC kis type ki state manage karega.
class SwitchBloc extends Bloc<SwitchEvent, SwitchState> {
  SwitchBloc() : super(SwitchState()) {
    //Kaunsa event listen karna hai aur us event ke aane par kaunsa function execute karna hai.
    on<EnableOrDisableNotification>(_enableOrDisableNotification);
    on<SliderEvent>(_slider);
  }

  void _enableOrDisableNotification(
    EnableOrDisableNotification events,
    //Emitter ka kaam hai BLoC se new state emit karna.
    Emitter<SwitchState> emit,
  ) {
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }

  void _slider(SliderEvent events, Emitter<SwitchState> emit) {
    emit(state.copyWith(slider: events.slider));
  }
}
