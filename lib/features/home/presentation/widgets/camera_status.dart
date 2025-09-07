import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class CameraStatus extends StatelessWidget {
  const CameraStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height:78.h,
            decoration: BoxDecoration(
                color: ColorManager.containerColor,
                borderRadius: BorderRadius.circular(17.r),
                border: Border.all(color: ColorManager.strokeContainerColor)
            ),
            child:Padding(
              padding:EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                spacing: 8.w,
                children: [
                  Icon(
                    Icons.video_camera_back_outlined,
                    color: ColorManager.green,
                    size: 35.sp,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Camera 1",
                        style: TextStyle(
                            color: ColorManager.textColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp
                        ),
                      ),
                      Text(
                        "Parking Lot A ",
                        style: TextStyle(
                            color: ColorManager.greyColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 54.69.w,
                    height:18.92.h ,
                    child: Switch(
                        value: false,
                        onChanged:(value){},
                      activeColor: ColorManager.textColor,
                      activeTrackColor: ColorManager.green,
                      inactiveTrackColor: ColorManager.greyColor,
                      inactiveThumbColor: ColorManager.textColor,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
