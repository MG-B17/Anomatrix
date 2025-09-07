import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/features/profile/presentation/screen/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/color/color_manager.dart';

class ProfileInfoWidget extends StatelessWidget {
  const ProfileInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        PushNavigation().navigation(context: context, screen:Profile());
      },
      child: Row(
        spacing: 10.w,
        children: [
          Container(
            width:67.w ,
            height:59.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCIyTZVXyb90oYHRiiX6YkNUc0CnzGwWjI3Q&s",
              fit: BoxFit.cover,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Menna Galal ",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: ColorManager.textColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold
                ),
              ),
              Text(
                "menna17@gmail.com",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: ColorManager.greyColor,
                    fontSize: 12.sp
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
