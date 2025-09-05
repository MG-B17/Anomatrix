import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class ProfileCustomTextFormFiled extends StatelessWidget {
  const ProfileCustomTextFormFiled({super.key,required this.label,required this.controller,this.isLastFiled=false});
  final String label ;
  final TextEditingController controller ;
  final bool isLastFiled ;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:EdgeInsets.symmetric(horizontal: 12.w),
          child: SizedBox(
            width: double.infinity,
            child: TextFormField(
              controller:controller,
              style: TextStyle(
                  color: ColorManager.textColor,
                  fontSize: 15.sp
              ),
              decoration: InputDecoration(
                  label: Text(
                    label,
                    style: TextStyle(
                        color: ColorManager.greyColor,
                        fontSize: 16.sp
                    ),
                  ),
                  border: InputBorder.none
              ),
            ),
          ),
        ),
       isLastFiled?SizedBox.shrink(): SizedBox(
          width: double.infinity,
          child: Divider(
            height: 1.5.h,
            color: ColorManager.secondaryColor,
          ),
        )
      ]
    );
  }
}
