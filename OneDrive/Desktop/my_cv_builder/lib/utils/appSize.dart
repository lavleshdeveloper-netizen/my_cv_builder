import 'package:flutter/material.dart';

class AppSize {
  static double height(
      {required BuildContext context, required double fraction}) {
    return MediaQuery.of(context).size.height * fraction;
  }

  static double width(
      {required BuildContext context, required double fraction}) {
    return MediaQuery.of(context).size.width * fraction;
  }
}
