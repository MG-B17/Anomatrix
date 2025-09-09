import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../color/color_manager.dart';

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({super.key,required this.errorMessage});

  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 10.h,horizontal: 10.w),
      child: AlertDialog(
        backgroundColor: ColorManager.drawerBackgroundColor,
        icon: Icon(
          Icons.error_outline,
          color: ColorManager.errorColor,
          size:30.sp,
        ),
        content: Text(
          errorMessage,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: ColorManager.textColor
          ),
        )
        ,),
    );
  }
}
