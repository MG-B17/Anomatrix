import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class ResultWidget extends StatelessWidget {
  const ResultWidget({super.key,required this.result,required this.dateAndTime,required this.placeName});

  final String result;
  final String dateAndTime;
  final String placeName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 10.h),
      child: Container(
        width: double.infinity,
        height: 78.h,
        decoration:BoxDecoration(
            color: ColorManager.containerColor,
            borderRadius: BorderRadius.circular(17.r),
            border: Border.all(color: ColorManager.strokeContainerColor)
        ),
        child: Padding(
          padding:EdgeInsets.symmetric(vertical: 10.h,horizontal: 12.w),
          child: Row(
            spacing: 12.w,
            children: [
              Icon(
                Icons.theater_comedy_outlined,
                color: Colors.red,
                size: 34.sp,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    result,
                    style: TextStyle(
                        color: ColorManager.textColor,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                  Text(
                    dateAndTime,
                    style: TextStyle(
                        color: ColorManager.greyColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp
                    ),
                  )
                ],
              ),
              const Spacer(),
              Text(
                placeName,
                style: TextStyle(
                    color: ColorManager.greyColor,
                    fontSize:14.sp ,
                    fontWeight: FontWeight.w500
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
