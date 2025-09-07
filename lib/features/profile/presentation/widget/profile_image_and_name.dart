import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class ProfileImageAndName extends StatelessWidget {
  const ProfileImageAndName({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:180.w ,
      height:179.h,
      child: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Container(
            width:180.w ,
            height:179.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCIyTZVXyb90oYHRiiX6YkNUc0CnzGwWjI3Q&s",
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding:EdgeInsets.symmetric(vertical: 10.h,horizontal: 10.w),
            child: Icon(
              Icons.camera_alt_outlined,
              color: ColorManager.textColor,
              size:37.sp,
            ),
          )
        ],
      ),
    );
  }
}
