import 'package:bloc_tutorial/bloc/login/login_bloc.dart';
import 'package:bloc_tutorial/bloc/login/login_event.dart';
import 'package:bloc_tutorial/bloc/login/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late LoginBloc _loginBloc;

  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loginBloc = LoginBloc();
  }

  @override
  void dispose() {
    _loginBloc.close();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _loginBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Login Screen')),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (previous, current) =>
                    previous.email != current.email,
                builder: (context, state) {
                  return TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    focusNode: emailFocusNode,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter your mail',
                    ),
                    onChanged: (value) {
                      context.read<LoginBloc>().add(EmailChanged(email: value));
                    },
                  );
                },
              ),

              const SizedBox(height: 20),

              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (previous, current) =>
                    previous.password != current.password,
                builder: (context, state) {
                  return TextFormField(
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                    focusNode: passwordFocusNode,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter your password',
                    ),
                    onChanged: (value) {
                      context.read<LoginBloc>().add(
                        PasswordChanged(password: value),
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: 20),

              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (previous, current) =>
                    previous.loginStatus != current.loginStatus,
                builder: (context, state) {
                  if (state.loginStatus == LoginStatus.loading) {
                    return const CircularProgressIndicator();
                  }

                  return ElevatedButton(
                    onPressed: () {
                      context.read<LoginBloc>().add(LoginApi());
                    },
                    child: const Text('Login'),
                  );
                },
              ),

              const SizedBox(height: 10),

              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (previous, current) =>
                    previous.message != current.message,
                builder: (context, state) {
                  return Text(state.message);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
