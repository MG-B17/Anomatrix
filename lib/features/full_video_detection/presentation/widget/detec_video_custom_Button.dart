import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';

class DetectVideoCustomButton extends StatelessWidget {
  const DetectVideoCustomButton({super.key,required this.onTap});

 final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 12.h,horizontal: 20.w),
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 41.h,
          decoration: BoxDecoration(
              color: ColorManager.containerColor,
              borderRadius: BorderRadius.circular(17.r),
              border: Border.all(color: ColorManager.strokeContainerColor)
          ),
          child: Center(
            child: Text(
              AppStrings.detect,
              style: TextStyle(
                  color: ColorManager.textColor,
                  fontWeight:FontWeight.w500 ,
                  fontSize: 18.sp
              ),
            ),
          ),
        ),
      ),
    );
  }
}
