import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/features/auth/reset_password/presentation/widgets/otp_form.dart';
import 'package:anomatrix/core/utils/widgets/screen_tittle_with_arrow_back.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/widgets/background_image.dart';

class Otp extends StatelessWidget {
  const Otp({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenTittleWithArrowBack(tittle: AppStrings.otp,),
              Expanded(
                  child: Stack(
                    children: [
                      BackgroundImage(),
                      OtpForm(),
                    ],
              ))
            ],
          )
      ),
    );
  }
}
