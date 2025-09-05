import 'package:anomatrix/features/auth/reset_password/presentation/screens/create_new_password.dart';
import 'package:anomatrix/features/auth/reset_password/presentation/screens/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/color/color_manager.dart';
import '../../../../../core/utils/strings/app_strings.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import 'otp_widget.dart';

class OtpForm extends StatelessWidget {
  const OtpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Column(
          spacing: 30.h,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.otpMessage,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 13.sp,
                  color: ColorManager.greyColor
              ),
            ),
            OtpWidget(),
            CustomButton(
                onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CreateNewPassword(),
                      ),
                    );

                },
                buttonText: AppStrings.send,
                width: double.infinity
            )
          ],
        ),
      ),
    );
  }
}
