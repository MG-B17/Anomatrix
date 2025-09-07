import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppNameWidget extends StatelessWidget {
  const AppNameWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      "assets/images/Anomatrix.png",
      width:151.w,
      height: 16.h,
    );
  }
}
