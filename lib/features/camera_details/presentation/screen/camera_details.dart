import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/camera_info.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/dispaly_camera.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/quick_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CameraDetails extends StatelessWidget {
  const CameraDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(screenTittle: AppStrings.cameraDetails, context: context),
      body: ScreenPadding(
        widget: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 18.h,
            children: [
              DisPlayCamera(),
              CameraInfo(),
              QuickActions(),
            ],
          ),
        ),
      ),
    );
  }
}
