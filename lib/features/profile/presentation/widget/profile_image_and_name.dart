import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class ProfileImageAndName extends StatelessWidget {
  const ProfileImageAndName({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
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
        Text(
          "Menna Galal",
          style: TextStyle(
              color: ColorManager.textColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold
          ),
        ),
        Text(
          "menna17@gmail.com",
          style: TextStyle(
              color: ColorManager.greyColor,
              fontSize: 15.sp
          ),
        ),
      ],
    );
  }
}
