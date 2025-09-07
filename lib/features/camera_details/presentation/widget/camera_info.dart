import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import 'information_widget.dart';

class CameraInfo extends StatelessWidget {
  const CameraInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: ColorManager.textFormStrokeColor),
          borderRadius: BorderRadius.circular(17.r),
          color: ColorManager.containerColor
      ),
      child: Column(
        children: [
          InformationWidget(
            infoTittle:AppStrings.type,
            info:"Suspicious Activity" ,
          ),
          InformationWidget(
            infoTittle:AppStrings.location,
            info:"Mall Entrance " ,
          ),
          InformationWidget(
            infoTittle:AppStrings.state,
            info:"Open",
            isLast: true,
          ),
        ],
      ),
    );
  }
}
