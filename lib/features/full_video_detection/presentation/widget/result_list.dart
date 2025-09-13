import 'package:anomatrix/features/full_video_detection/domain/entity/video_detection_response.dart';
import 'package:anomatrix/features/full_video_detection/presentation/widget/result_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';

class ResultList extends StatelessWidget {
  const ResultList({super.key,required this.videoDetectionResponseEntity});
  final VideoDetectionResponseEntity videoDetectionResponseEntity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:EdgeInsets.only(top: 15.h),
          child: Text(
            AppStrings.results,
            style: TextStyle(
                color: ColorManager.textColor,
                fontWeight:FontWeight.w500 ,
                fontSize: 16.sp
            ),
          ),
        ),
        ResultWidget(
            result: videoDetectionResponseEntity.status,
            dateAndTime:videoDetectionResponseEntity.activityType,
            placeName:videoDetectionResponseEntity.cameraId
        )
      ],
    );
  }
}
