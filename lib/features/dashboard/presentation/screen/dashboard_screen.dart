import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/features/dashboard/presentation/widgets/dashboards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../widgets/camera_status.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: customAppBar(screenTittle: AppStrings.dashboard, context: context),
      body: CustomScrollView(
        slivers: <Widget>[
          DashBoards(),
          SliverPadding(
            padding:EdgeInsets.only(top: 16.h,right: 16.w,left: 16.w,),
            sliver: SliverToBoxAdapter(
              child: Text(
                AppStrings.cameraStatus,
                style: TextStyle(
                    color: ColorManager.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                childCount: 5,
                    (context,index)=>CameraStatus()),
          ),
        ],
      ),
    );
  }
}
