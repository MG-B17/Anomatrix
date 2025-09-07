import 'package:anomatrix/features/camera_details/presentation/widget/qucik_action_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.quickAction,
          style: TextStyle(
              color: ColorManager.textColor,
              fontSize: 16.sp
          ),
        ),
        SizedBox(
          height: 114.h,
          width: double.infinity,
          child: Row(
            children: [
              QuickActionWidget(text:AppStrings.confirmResponse,onTap: (){},icon:Icons.done,),
              const Spacer(),
              QuickActionWidget(text:AppStrings.callSupport,onTap: (){},icon: Icons.phone,)
            ],
          ),
        ),
        SizedBox(
          height: 114.h,
          width: double.infinity,
          child: Row(
            children: [
              QuickActionWidget(text:AppStrings.dispatchPatrol,onTap: (){},icon: Icons.shield_moon,),
              const Spacer(),
              QuickActionWidget(text:AppStrings.addNote,onTap: (){},icon: Icons.note_alt_outlined,)
            ],
          ),
        ),
      ],
    );
  }
}
