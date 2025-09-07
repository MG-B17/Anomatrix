import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/dispaly_camera.dart';
import 'package:anomatrix/features/home/presentation/widgets/drawer/app_drawer.dart';
import 'package:anomatrix/features/home/presentation/widgets/camera_status.dart';
import 'package:anomatrix/features/home/presentation/widgets/dasboard_widget.dart';
import 'package:anomatrix/features/home/presentation/widgets/dash_board.dart';
import 'package:anomatrix/features/home/presentation/widgets/home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      body: CustomScrollView(
        slivers: <Widget>[
          HomeAppBar(),
          DashBoard(),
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
              childCount: 2,
                    (context,index)=>CameraStatus()),
          ),
          SliverPadding(
            padding:EdgeInsets.only(top: 10.h,right: 16.w,left: 16.w,),
            sliver: SliverToBoxAdapter(
              child: Text(
                AppStrings.liveCamera,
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
              childCount: 10,
                  (context,index)=>DisPlayCamera(),
            ),
          )
        ],
      ),
    );
  }
}
