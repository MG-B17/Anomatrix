import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/features/full_video_detection/presentation/screen/full_video_detection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/color/color_manager.dart';
import '../../../../../core/utils/strings/app_strings.dart';
import 'app_feature_widget.dart';

class AppFeatures extends StatelessWidget {
  const AppFeatures({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 18.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.applicationFeatures,
          style: TextStyle(
              color: ColorManager.greyColor,
              fontSize: 16.sp
          ),
        ),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.dashboard,onTap:(){},),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.addCamera,onTap:(){}),
        AppFeatureWidget(
            icon: "assets/images/logo.png",
            featureName:AppStrings.fullVideoDetection,
            onTap:(){
              PushNavigation().navigation(context: context, screen: FullVideoDetection());
            },
        ),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.notifications,onTap:(){}),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.teamManagement,onTap:(){}),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.aboutAndHelp,onTap:(){}),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.logout,onTap:(){},featureColor: ColorManager.errorColor,),
      ],
    );
  }
}
