// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

import '../util/styles.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({
    super.key,
    // Remove super.key since it's not a valid parameter
    required this.hintText,
    required this.labelText,
    required this.onChanged,
  });

  final String hintText;
  final String labelText;
  final void Function(String) onChanged;

  @override
  _PasswordTextFieldState createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _obscureText,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: robotoMedium.copyWith(color: Theme.of(context).canvasColor),
        suffixIcon: IconButton(
          icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
        focusedBorder: InputBorder.none,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password is required';
        } else if (value.length < 8) {
          return 'Password Terlalu Pendek';
        }
        return null;
      },
      onChanged: widget.onChanged, // Update to widget.onChanged
    );
  }
}
