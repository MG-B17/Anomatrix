import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/widgets/app_name_widget.dart';
import 'package:anomatrix/features/home/presentation/widgets/drawer/app_features.dart';
import 'package:anomatrix/features/home/presentation/widgets/drawer/profile_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor:ColorManager.drawerBackgroundColor,
      child: Padding(
        padding:EdgeInsets.symmetric(vertical: 36.h,horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            spacing: 30.h,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppNameWidget(),
              ProfileInfoWidget(),
              AppFeatures(),
            ],
          ),
        ),
      ),
    );
  }
}
