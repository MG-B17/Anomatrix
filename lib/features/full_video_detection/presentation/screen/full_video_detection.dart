import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/full_video_detection/presentation/widget/result_widget.dart';
import 'package:anomatrix/features/full_video_detection/presentation/widget/upload_video_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FullVideoDetection extends StatelessWidget {
  const FullVideoDetection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(screenTittle: AppStrings.fullVideoDetection, context: context),
      body: ScreenPadding(
        widget: CustomScrollView(
          slivers:<Widget>[
            UploadVideoWidget(onTap: (){}),
            //result text
            SliverPadding(
              padding:EdgeInsets.only(top: 15.h),
              sliver: SliverToBoxAdapter(
                child: Text(
                  AppStrings.results,
                  style: TextStyle(
                      color: ColorManager.textColor,
                      fontWeight:FontWeight.w500 ,
                      fontSize: 16.sp
                  ),
                ),
              ),
            ),
            //result list
            SliverList(
                delegate: SliverChildBuilderDelegate(
                        (context,index)=>ResultWidget(
                        result: "Theft",
                        dateAndTime: "00:05:25 - 00:05:25",
                        placeName: "Gate 3 "
                    ),
                  childCount: 10
                ),
            )
          ] ,
        ),
      ),
    );
  }
}
