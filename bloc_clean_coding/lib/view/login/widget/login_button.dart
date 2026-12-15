import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  final _formKey;
  const LoginButton({super.key, required this._formKey});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          print("I am here");
        }
      },
      child: Text("Login"),
    );
  }
}
