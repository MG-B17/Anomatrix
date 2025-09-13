import 'package:anomatrix/core/utils/widgets/custom_button.dart';
import 'package:anomatrix/core/utils/widgets/error_dialog.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
import 'package:anomatrix/features/profile/presentation/controller/state.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_custom_text_form_filed.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_image_and_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/validator/app_validator.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({
    super.key,
    required this.rule,
    required this.name,
    required this.email,
    required this.phone,
    required this.companyAndRegion,
    required this.location,
  });

  final String? rule;
  final String? name;
  final String? email;
  final String? phone;
  final String? location;
  final String? companyAndRegion;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final roleController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final companyAndRegionController = TextEditingController();
  final locationController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    roleController.text = widget.rule ?? "";
    nameController.text = widget.name ?? "";
    emailController.text = widget.email ?? "";
    phoneController.text = widget.phone ?? "";
    companyAndRegionController.text = widget.companyAndRegion ?? "";
    locationController.text = widget.location ?? "";
  }

  @override
  void dispose() {
    roleController.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    companyAndRegionController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileStates>(
      listener: (context, state) {
        if (state is UpdateProfileFail) {
          showDialog(
            context: context,
            builder: (_) => AppDialog(errorMessage: state.errorMessage),
          );
        } else if (state is UpdateProfileSuccess) {
          showDialog(
            context: context,
            builder: (_) => AppDialog(
              errorMessage: state.message,
              icon: Icons.done,
              iconColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20.h,
            children: [
              ProfileImageAndName(),
              SizedBox(
                width: 330.w,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10.h,
                    children: [
                      ProfileCustomTextFormFiled(
                        label: AppStrings.role,
                        controller: roleController,
                      ),
                      ProfileCustomTextFormFiled(
                        label: AppStrings.name,
                        controller: nameController,
                      ),
                      ProfileCustomTextFormFiled(
                        label: AppStrings.email,
                        controller: emailController,
                        validation: (value) {
                          return AppValidator.validate(
                            input: value!,
                            type: ValidationType.email,
                          );
                        },
                      ),
                      ProfileCustomTextFormFiled(
                        label: AppStrings.phoneNumber,
                        controller: phoneController,
                      ),
                      ProfileCustomTextFormFiled(
                        label: AppStrings.companyAndRegion,
                        controller: companyAndRegionController,
                      ),
                      ProfileCustomTextFormFiled(
                        label: AppStrings.location,
                        controller: locationController,
                      ),
                    ],
                  ),
                ),
              ),
              state is LoadingUpdateProfile
                  ? const LoadingWidget()
                  : CustomButton(
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    ProfileCubit.get(context).updateProfile(
                      email: emailController.text,
                      company: companyAndRegionController.text,
                      location: locationController.text,
                      name: nameController.text,
                      role: roleController.text,
                      imageUrl: "",
                      phoneNumber: phoneController.text,
                    );
                  }
                },
                buttonText: AppStrings.update,
                width: double.infinity,
              )
            ],
          ),
        );
      },
    );
  }
}
