import 'dart:developer';
import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/core/utils/widgets/app_text_span.dart';
import 'package:anomatrix/features/auth/reset_password/presentation/screens/congrats_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/strings/app_strings.dart';
import '../../../../../core/utils/validator/app_validator.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/custom_text_field.dart';
import '../../../login/presentation/screen/login.dart';

class CreateForm extends StatelessWidget {
  CreateForm({super.key});
  final _confirmPasswordController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  spacing: 15.h,
                  children: [
                    CustomTextField(
                      hideInput: true,
                      prefixIcon: Icons.lock_outline,
                      controller: _passwordController,
                      hintText: AppStrings.password,
                      keyBoardType: TextInputType.visiblePassword,
                      validator: (value) {
                        return AppValidator.validate(
                          input: value?? "",
                          type: ValidationType.password,
                        );
                      },
                    ),
                    CustomTextField(
                      hideInput: true,
                      prefixIcon: Icons.lock_outline,
                      controller: _confirmPasswordController,
                      hintText: AppStrings.confirmPassword,
                      keyBoardType: TextInputType.visiblePassword,
                      validator: (value) {
                        return AppValidator.validate(
                          input: value??"",
                          type: ValidationType.confirmpassword,
                          otherValue: _passwordController.text
                        );
                      },
                    ),
                    CustomButton(
                      width: double.infinity,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          log(AppStrings.resetPassword);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CongratsScreen(),
                            ),
                          );
                        }
                      },
                      buttonText: AppStrings.reset,
                    ),//password
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
