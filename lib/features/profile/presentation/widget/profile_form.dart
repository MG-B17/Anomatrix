import 'package:anomatrix/core/utils/widgets/custom_button.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';

class ProfileForm extends StatelessWidget {
  ProfileForm({super.key,required this.rule,required this.name,required this.email,required this.phone});

  final String rule ;
  final String name ;
  final String email;
  final String phone;
  final TextEditingController roleController =TextEditingController();
  final TextEditingController nameController =TextEditingController();
  final TextEditingController emailController =TextEditingController();
  final TextEditingController phoneController =TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    roleController.text=rule;
    nameController.text=name;
    emailController.text=email;
    phoneController.text=phone;
    return Form(
      key: formKey,
      child: Column(
        spacing: 30.h,
        children: [
          Container(
            width:330.w ,
            decoration: BoxDecoration(
                border: Border.all(color: ColorManager.textFormStrokeColor),
                borderRadius: BorderRadius.circular(17.r)
            ),
            child: Padding(
              padding:EdgeInsets.symmetric(vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8.h,
                children: [
                  ProfileCustomTextFormFiled(label: AppStrings.role, controller: roleController),
                  ProfileCustomTextFormFiled(label: AppStrings.name, controller: nameController),
                  ProfileCustomTextFormFiled(label: AppStrings.email, controller: emailController),
                  ProfileCustomTextFormFiled(label: AppStrings.phoneNumber, controller: phoneController,isLastFiled: true,),
                ],
              ),
            ),
          ),
          CustomButton(
              onTap: (){},
              buttonText: AppStrings.changePassword,
              width: double.infinity
          )
        ],
      ),
    );
  }
}
