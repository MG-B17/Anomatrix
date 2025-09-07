import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../color/color_manager.dart';
import '../strings/app_strings.dart';

class ScreenTittleWithArrowBack extends StatelessWidget {
  const ScreenTittleWithArrowBack({super.key, required this.tittle});
  final String tittle ;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.only(top: 20.h,left: 10.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: ColorManager.textColor,
                size: 24.sp,
              )
          ),
          Text(
            tittle,
            style: TextStyle(
              color: ColorManager.styleTextColor,
              fontSize: 25.sp,
            ),
          ),
        ],
      ),
    );
  }
}
