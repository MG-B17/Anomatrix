import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';

class UploadVideoWidget extends StatelessWidget {
  const UploadVideoWidget({super.key,required this.onTap});

  final void Function()? onTap ;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        spacing: 5.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.uploadVideo,
            style: TextStyle(
                color: ColorManager.textColor,
                fontWeight:FontWeight.w500 ,
                fontSize: 16.sp
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Container(
              width:double.infinity ,
              height:217.h,
              decoration: BoxDecoration(
                  color: ColorManager.containerColor,
                  borderRadius: BorderRadius.circular(17.r),
                  border: Border.all(color: ColorManager.strokeContainerColor)
              ),
              child: Column(
                spacing: 8.h,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.upload_file,
                    color: ColorManager.strokeContainerColor,
                    size: 100.sp,
                  ),
                  Text(
                    AppStrings.browserToUpload,
                    style: TextStyle(
                        color: ColorManager.textColor,
                        fontSize:15.sp ,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                  Text(
                    AppStrings.fileType,
                    style: TextStyle(
                        color: ColorManager.greyColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
