import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/dispaly_camera.dart';
import 'package:anomatrix/features/home/presentation/widgets/dasboard_widget.dart';
import 'package:anomatrix/features/home/presentation/widgets/dash_board.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenPadding(
        widget: Column(
          spacing: 10.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                    onPressed:(){
                      Scaffold.of(context).openDrawer();
                    },
                    icon:Icon(
                      Icons.menu,
                      size: 24.sp,
                      color: ColorManager.styleTextColor,
                    )
                ),
                const Spacer(),
                Image.asset(
                  "assets/images/Anomatrix.png",
                  width:151.w ,
                  height:16.h,
                ),
                const Spacer(),
                Image.asset(
                  "assets/images/logo.png",
                  width:68.w ,
                  height:68.h,
                ),
              ],
            ),
            DashBoard(),
            Text(
              AppStrings.cameraStatus,
              style: TextStyle(
                color: ColorManager.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp
              ),
            ),
            Container(
              width: double.infinity,
              height:78.h,
              decoration: BoxDecoration(
                color: ColorManager.containerColor,
                borderRadius: BorderRadius.circular(17.r),
                border: Border.all(color: ColorManager.strokeContainerColor)
              ),
              child:Padding(
                padding:EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  spacing: 8.w,
                  children: [
                    Icon(
                      Icons.video_camera_back_outlined,
                      color: ColorManager.green,
                      size: 35.sp,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Camera 1",
                          style: TextStyle(
                            color: ColorManager.textColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp
                          ),
                        ),
                        Text(
                          "Parking Lot A ",
                          style: TextStyle(
                            color: ColorManager.greyColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),

                  ],
                ),
              ),
            ),
            Text(
              AppStrings.liveCamera,
              style: TextStyle(
                  color: ColorManager.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                  itemBuilder: (context,index)=>DisPlayCamera(),
                  separatorBuilder:(context,index)=>SizedBox(height: 10.h,),
                  itemCount:10
              ),
            )
          ],
        ),
      ),
    );
  }
}
