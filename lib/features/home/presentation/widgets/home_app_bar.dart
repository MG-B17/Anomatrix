import 'package:anomatrix/core/utils/widgets/app_name_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      leading: IconButton(
          onPressed:(){
            Scaffold.of(context).openDrawer();
          },
          icon:Icon(
            Icons.menu,
            size: 24.sp,
            color: ColorManager.styleTextColor,
          )
      ),
      title: AppNameWidget(),
      centerTitle: true,
      actions: [
        Image.asset(
          "assets/images/logo.png",
          width:68.w ,
          height:68.h,
        )
      ],
      pinned: true,
    );
  }
}
