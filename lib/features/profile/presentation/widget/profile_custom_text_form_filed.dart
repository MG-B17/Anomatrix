import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class ProfileCustomTextFormFiled extends StatelessWidget {
  const ProfileCustomTextFormFiled({super.key,required this.label,required this.controller});
  final String label ;
  final TextEditingController controller ;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:EdgeInsets.symmetric(horizontal: 12.w),
          child: SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                Text(
                  label,
                  style: TextStyle(
                      color: ColorManager.textColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    controller:controller,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                        color: ColorManager.greyColor,
                        overflow: TextOverflow.ellipsis,
                        fontSize: 15.sp,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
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
