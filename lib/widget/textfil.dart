import 'package:flutter/material.dart';

import '../util/styles.dart';

// ignore: must_be_immutable
class TextFil extends StatelessWidget {
  TextFil({
    required this.hintText,
    required this.labelText,
    this.obscureText,
    this.validate,
    this.keyboardType,
    super.key,
    this.onChanged,
    this.controller,
    this.width,
    this.enabled,
    this.initialValue,
    this.readOnly,
  });

  String hintText;
  double? width;
  String labelText;
  bool? obscureText;
  TextInputType? keyboardType;
  FormFieldValidator<String>? validate;
  void Function(String)? onChanged;
  TextEditingController? controller;
  bool? enabled;
  bool? readOnly;
  String? initialValue;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      margin: const EdgeInsets.only(),
      child: TextFormField(
        readOnly: readOnly ?? false,
        initialValue: initialValue,
        enabled: enabled ?? true,
        keyboardType: keyboardType ?? TextInputType.text,
        validator: validate,
        obscureText: obscureText ?? false,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle:
              robotoMedium.copyWith(color: Theme.of(context).canvasColor),
          focusedBorder: InputBorder.none,
        ),
        onChanged: onChanged,
        controller: controller,
      ),
    );
  }
}
