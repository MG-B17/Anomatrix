import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class DashboardWidget extends StatelessWidget {
  const DashboardWidget({super.key,required this.percent,required this.number,required this.tittle});

  final String tittle ;
  final String number ;
  final String percent ;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 103.w,
      height:130.h,
      decoration: BoxDecoration(
          border: Border.all(color: ColorManager.strokeContainerColor),
          borderRadius: BorderRadius.circular(17.r),
          color: ColorManager.containerColor
      ),
      child:Column(
        spacing: 8.h,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            tittle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: ColorManager.greyColor,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500
            ),
          ),
          Text(
            number,
            style: TextStyle(
                color: ColorManager.textColor,
                fontSize: 24.sp,
                fontWeight: FontWeight.w500
            ),
          ),
          Text(
            percent,
            style: TextStyle(
                color: Colors.green,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500
            ),
          )
        ],
      ),
    );
  }
}
