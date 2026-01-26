import 'package:flutter/material.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/appSize.dart';

class Customebtn extends StatelessWidget {
  final Color? btnColor;
  final String btnText;
  final VoidCallback onpressed;
  const Customebtn({
    super.key,
    this.btnColor,
    required this.btnText,
    required this.onpressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpressed,
      child: Container(
        width: AppSize.width(context: context, fraction: 0.7),
        height: AppSize.height(context: context, fraction: 0.053),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: AppColors.blue),
          color: btnColor ?? AppColors.blue,
        ),
        child: Center(
          child: Text(
            btnText,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
