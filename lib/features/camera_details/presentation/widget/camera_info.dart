import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import 'information_widget.dart';

class CameraInfo extends StatelessWidget {
  const CameraInfo({super.key,required this.type,required this.cameraLocation,required this.status});

  final String type;
  final String cameraLocation;
  final String status;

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
            info:type,
          ),
          InformationWidget(
            infoTittle:AppStrings.location,
            info:cameraLocation,
          ),
          InformationWidget(
            infoTittle:AppStrings.state,
            info:status,
            isLast: true,
          ),
        ],
      ),
    );
  }
}
