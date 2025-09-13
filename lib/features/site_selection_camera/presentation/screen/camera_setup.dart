import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/screen/add_camera_manual.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/screen/scan_site.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../widget/card_widget.dart';

class CameraSetup extends StatelessWidget {
  const CameraSetup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      appBar: customAppBar(
        screenTittle: AppStrings.selectyoursite,
        context: context,
      ),
      body: ScreenPadding(
        widget: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30.h,),
              ReusableCardWidget(
                text: 'Auto-Discovery',
                imageWidget: Image.asset('assets/images/Globe.png'),
                onTap: () {
                  PushNavigation().navigation(context: context, screen: ScanSite());
                },
              ),
              SizedBox(height: 70.h,),
              ReusableCardWidget(
                text: 'Manual Enter',
                imageWidget: Image.asset('assets/images/Add_Plus_Circle.png'),
                onTap: () {
                  PushNavigation().navigation(context: context, screen: AddCameraManual());
                },
              ),
              SizedBox(height: 90.h,),
          
            ],
          ),
        ),
      ),
    );
  }
}
