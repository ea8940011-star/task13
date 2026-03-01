import 'package:flutter/material.dart';

class PasswordTextFormFeild extends StatefulWidget {
  const PasswordTextFormFeild({super.key, required this.hintText});
  final String hintText;

  @override
  State<PasswordTextFormFeild> createState() => _PasswordTextFormFeildState();
}

class _PasswordTextFormFeildState extends State<PasswordTextFormFeild> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: widget.hintText,

        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
          icon: Icon(obscureText ? Icons.visibility_off : Icons.remove_red_eye),
        ),
      ),
      validator: (input) {
        if (input!.isEmpty) {
          return 'please enter your password';
        } else if (input.length < 6) {
          return 'password must be at least 6 characters';
        }
        return null;
      },
    );
  }
}
