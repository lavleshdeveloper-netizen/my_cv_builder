import 'package:flutter/material.dart';
import 'package:resume_builder/utils/appColors.dart';

class CustomeTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final TextInputType? textInputType;
  final Widget? suffixIcon;
  final FormFieldValidator? validator;
  final bool? obscureText;
  final bool? filled;
  final Color? fillColor;
  final Color? borderColor;
  final Icon? prefixIcon;
  final FormFieldSetter<String>? onSave;
  final int? maxLines;
  final FocusNode? focusNode;
  const CustomeTextfield({
    required this.controller,
    this.hintText,
    this.labelText,
    this.textInputType,
    this.suffixIcon,
    this.validator,
    this.obscureText,
    this.filled,
    this.fillColor,
    this.borderColor,
    this.prefixIcon,
    this.onSave,
    this.maxLines,
    this.focusNode,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
      child: TextFormField(
        keyboardType: textInputType,
        controller: controller,
        focusNode: focusNode,
        onSaved: onSave,
        maxLines: maxLines ?? 1,
        obscureText: obscureText ?? false,
        decoration: InputDecoration(
          filled: filled,
          fillColor: fillColor,
          focusColor: AppColors.blue,
          suffixIcon: suffixIcon,

          prefixIcon: prefixIcon,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: borderColor ?? AppColors.black),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          hint: Text(hintText ?? '', style: TextStyle(color: AppColors.black)),
          label: Text(
            labelText ?? '',
            style: TextStyle(color: AppColors.black),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
