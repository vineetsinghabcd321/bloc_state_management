import 'package:bloc_clean_coding/bloc/login_states.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_events.dart';

class LoginBloc extends Bloc<LoginEvents, LoginStates> {
  LoginBloc() : super(const LoginStates()) {
    on<EmailChange>(_onEmailChanged);
  }
  void _onEmailChanged(EmailChange event, Emitter<LoginStates> emit) {
    emit(state.copyWith(email: event.email));
  }
}
