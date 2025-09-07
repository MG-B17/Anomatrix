import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class InformationWidget extends StatelessWidget {
  const InformationWidget({super.key,required this.infoTittle,required this.info,this.isLast=false});

  final String infoTittle;
  final String info;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(horizontal: 10.w,vertical: 10.h),
      child: Column(
        spacing : 10.h,
        children: [
          Row(
            children: [
              Text(
                infoTittle,
                style: TextStyle(
                    color: ColorManager.textColor,
                    fontSize: 16.sp
                ),
              ),
              const Spacer(),
              Text(
                info,
                style: TextStyle(
                    color: ColorManager.greyColor,
                    fontSize: 15.sp
                ),
              )
            ],
          ),
          isLast ? SizedBox.shrink():SizedBox(
            width: double.infinity,
            child: Divider(
              height: 1.2.h,
              color: ColorManager.textFormStrokeColor,
            ),
          ),
        ],
      ),
    );
  }
}
