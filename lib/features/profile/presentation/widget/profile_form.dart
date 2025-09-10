import 'package:anomatrix/core/utils/widgets/custom_button.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/strings/app_strings.dart';

class ProfileForm extends StatelessWidget {
  ProfileForm({super.key,required this.rule,required this.name,required this.email,required this.phone,required this.password,required this.companyAndRegion,required this.location});

  final String? rule ;
  final String? name ;
  final String? email;
  final String? phone;
  final String? password;
  final String? location;
  final String? companyAndRegion;
  final TextEditingController roleController =TextEditingController();
  final TextEditingController nameController =TextEditingController();
  final TextEditingController emailController =TextEditingController();
  final TextEditingController phoneController =TextEditingController();
  final TextEditingController passwordController =TextEditingController();
  final TextEditingController companyAndRegionController =TextEditingController();
  final TextEditingController locationController =TextEditingController();

 final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    roleController.text=rule??"";
    nameController.text=name??"";
    emailController.text=email??"";
    phoneController.text=phone??"";
    passwordController.text=password??"";
    companyAndRegionController.text=companyAndRegion??"";
    locationController.text=location??"";
    return Form(
      key: formKey,
      child: Column(
        spacing: 30.h,
        children: [
          SizedBox(
            width:330.w ,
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
                  ProfileCustomTextFormFiled(label: AppStrings.phoneNumber, controller: phoneController),
                  ProfileCustomTextFormFiled(label: AppStrings.password, controller: passwordController),
                  ProfileCustomTextFormFiled(label: AppStrings.companyAndRegion, controller: companyAndRegionController),
                  ProfileCustomTextFormFiled(label: AppStrings.location, controller: locationController),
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
