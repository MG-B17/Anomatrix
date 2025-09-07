import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/color/color_manager.dart';

class AppFeatureWidget extends StatelessWidget {
  const AppFeatureWidget({super.key,required this.icon,required this.featureName,this.featureColor=ColorManager.textColor,required this.onTap});

  final String icon;
  final String featureName;
  final Color featureColor;
  final void Function()? onTap;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        spacing: 10.w,
        children: [
          Image.asset(
            icon,
            width:15.w ,
            height:15.h,
            color: featureColor,
          ) ,
          Text(
            featureName,
            style: TextStyle(
                color: featureColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold
            ),
          )
        ],
      ),
    );
  }
}
