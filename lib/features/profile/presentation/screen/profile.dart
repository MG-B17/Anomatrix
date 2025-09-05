import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_custom_text_form_filed.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_form.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_image_and_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Profile extends StatelessWidget {
  Profile({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed:(){},
            icon:Icon(
              Icons.arrow_back,
              size: 24.sp,
              color: ColorManager.textColor,
            )
        ),
        title: Text(
          AppStrings.profile,
          style: TextStyle(
            color: ColorManager.textColor,
            fontSize: 20.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:EdgeInsets.symmetric(horizontal: 24.w,vertical: 5.h),
          child: Column(
            spacing: 15.h,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileImageAndName(),
              Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.account,
                    style: TextStyle(
                      color: ColorManager.textColor,
                      fontSize: 20.sp
                    ),
                  ),
                  ProfileForm(
                    rule: "Admin",
                    name: "menna Galal",
                    email: "menna17@gmail.com",
                    phone: "01033589095",
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
