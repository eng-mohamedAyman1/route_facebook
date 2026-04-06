import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
  String hintText;
  bool obscureText;
  bool isPassword;
  final TextInputType keyboardType;
  TextEditingController? controller;
  String? Function(String?)? validation;
  CustomTextFormField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.validation,
    this.obscureText = false,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autocorrect: true,
      style: TextStyle(fontSize: 18, fontWeight: .w400, color: AppColors.black),
      obscureText: widget.obscureText,
      obscuringCharacter: "*",
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      controller: widget.controller,
      validator:  widget.validation,
      keyboardType: widget.keyboardType,
      autovalidateMode:AutovalidateMode.onUserInteraction ,
      decoration: InputDecoration(
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    widget.obscureText = !widget.obscureText;
                  });
                },
                icon: Icon(
                  widget.obscureText ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.grey,
                ),
              )
            : null,
        hintText: widget.hintText,
        hintStyle: TextStyle(
          fontSize: 15,
          fontWeight: .w400,
          color: AppColors.grey,
        ),
        fillColor: AppColors.textFieldFillColor,
        focusColor: AppColors.textFieldFillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.red),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.grey),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.red),
        ),
        filled: true,
      ),
    );
  }
}
