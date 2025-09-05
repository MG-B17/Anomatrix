import 'dart:developer';

import 'package:anomatrix/features/auth/reset_password/presentation/screens/otp.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/strings/app_strings.dart';
import '../../../../../core/utils/validator/app_validator.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/custom_text_field.dart';

class ResetForm extends StatelessWidget {
   ResetForm({super.key});
  final _emailController = TextEditingController();
   final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
     return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _emailController,
                      prefixIcon: Icons.person_2_outlined,
                      hintText: AppStrings.email,
                      keyBoardType: TextInputType.emailAddress,
                      validator: (input) {
                        return AppValidator.validate(
                          input: input!,
                          type: ValidationType.email,
                        );
                      },
                    ),
                    SizedBox(
                      height: 30.h,
                    ),

                    CustomButton(
                      width: 300.w,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          log(AppStrings.send);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Otp(),
                            ),
                          );
                        }
                      },
                      buttonText: AppStrings.send,
                    ),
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
