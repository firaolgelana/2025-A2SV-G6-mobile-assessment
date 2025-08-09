import 'package:chat_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class TextFieldComp extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final bool obscureText;
  final TextInputType type;
  const TextFieldComp({
    super.key,
    this.controller,
    this.hintText,
    this.obscureText = false,
    this.type = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(4.0)),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: AppColors.greyShade),
        hintText: hintText,
      ),
      obscureText: obscureText,
      keyboardType: type,
    );
  }
}
