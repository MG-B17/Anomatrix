import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/loading_widget.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 20.h),
      child: Column(
        spacing: 10.h,
        children: [
          LoadingWidget(),
          Text(
              AppStrings.loadingVideoStatement,
              textAlign: TextAlign.center,
              style:TextStyle(
                  color: ColorManager.textColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500
              )
          )
        ],
      ),
    );
  }
}
