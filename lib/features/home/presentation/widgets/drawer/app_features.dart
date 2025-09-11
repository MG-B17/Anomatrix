import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/core/utils/widgets/error_dialog.dart';
import 'package:anomatrix/features/about/screen/about_screen.dart';
import 'package:anomatrix/features/auth/login/presentation/screen/login.dart';
import 'package:anomatrix/features/dashboard/presentation/screen/dashboard_screen.dart';
import 'package:anomatrix/features/full_video_detection/presentation/screen/full_video_detection.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
import 'package:anomatrix/features/profile/presentation/controller/state.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/screen/site_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.dashboard,onTap:(){
          PushNavigation().navigation(context: context, screen: DashboardScreen());
        },),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.addCamera,onTap:(){
          PushNavigation().navigation(context: context, screen:SiteSelectionScreen());
        }),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.fullVideoDetection, onTap:(){
              PushNavigation().navigation(context: context, screen: FullVideoDetection());
            },),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.notifications,onTap:(){}),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.teamManagement,onTap:(){}),
        AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.aboutAndHelp,onTap:(){
          PushNavigation().navigation(context: context, screen: AboutScreen());
        }),
        BlocConsumer<ProfileCubit,ProfileStates>(
          listener: (context,state){
            if(state is LoadingLogout){
              showDialog(context: context, builder:(context)=>AppDialog(errorMessage: "Please wait"));
            }if (state is LogoutSuccess){
              showDialog(context: context, builder:(context)=>AppDialog(errorMessage: state.message));
              Future.delayed(const Duration(seconds: 3),(){
                PushNavigationAndRemove().navigation(context: context, screen: Login());
              });
            }
          },
          builder: (context,state){
            return AppFeatureWidget(icon: "assets/images/logo.png", featureName:AppStrings.logout,onTap:(){
              ProfileCubit.get(context).logout();
            },featureColor: ColorManager.errorColor,);
          },
        ),
      ],
    );
  }
}
