import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/screen_tittle_with_arrow_back.dart';
import 'package:anomatrix/features/auth/login/presentation/widgets/login_form.dart';
import 'package:anomatrix/features/auth/reset_password/presentation/widgets/create_form.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/widgets/background_image.dart';
import '../../../../../core/utils/widgets/screen_tittle_with_logo.dart';

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             ScreenTittleWithArrowBack(tittle: AppStrings.resetPassword),
              Expanded(
                child: Stack(
                  children: [
                    BackgroundImage(),
                    CreateForm()
                  ],
                ),
              )
            ],
          )
      ),
    );
  }
}
