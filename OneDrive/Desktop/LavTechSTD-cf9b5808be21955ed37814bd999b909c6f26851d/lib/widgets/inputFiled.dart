import 'package:flutter/material.dart';
import 'package:lavlesh_portfolio/widgets/containerglass.dart';


class InputFiled extends StatelessWidget {
  final String labelText;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
   int maxLines = 1;
   InputFiled({
    super.key,
    required this.labelText,
    this.validator,
    required this.controller,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return ContainerGlasso(
      height: 50,
      width: double.infinity,
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: labelText,
      
          // border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        ),
        validator: validator,
      ),
    );
  }
}
