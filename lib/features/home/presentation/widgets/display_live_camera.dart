import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../camera_details/presentation/screen/camera_details.dart';

class DisPlayLiveCamera extends StatelessWidget {
  const DisPlayLiveCamera({super.key,required this.url,required this.id});
  final String url ;
  final int id;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.w),
      child: InkWell(
        onTap: (){
          PushNavigation().navigation(context: context, screen:CameraDetails(id:id,));
        },
        child: Container(
          width: double.infinity,
          height:190.h,
          decoration: BoxDecoration(
              color: ColorManager.greyColor,
              borderRadius: BorderRadius.circular(10.r)
          ),
          child:Icon(
            Icons.camera_alt_outlined,
            size: 100.sp,
            color: ColorManager.secondaryColor,
          ),
        ),
      ),
    );
  }
}