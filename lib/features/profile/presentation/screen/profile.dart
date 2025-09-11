import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
import 'package:anomatrix/features/profile/presentation/controller/state.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_custom_text_form_filed.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_form.dart';
import 'package:anomatrix/features/profile/presentation/widget/profile_image_and_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Profile extends StatelessWidget {
  Profile({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit,ProfileStates>(
      listener: (context,state){},
      builder: (context,state){
          return Scaffold(
            appBar:customAppBar(screenTittle: AppStrings.profile, context: context),
            body: SingleChildScrollView(
              child: Padding(
                padding:EdgeInsets.symmetric(horizontal: 24.w,vertical: 5.h),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ProfileForm(
                      rule: ProfileCubit.get(context).originalUserData.role,
                      name: ProfileCubit.get(context).originalUserData.name,
                      email: ProfileCubit.get(context).originalUserData.email,
                      phone:ProfileCubit.get(context).originalUserData.phoneNumber,
                      companyAndRegion: ProfileCubit.get(context).originalUserData.company,
                      location: ProfileCubit.get(context).originalUserData.location,
                    )
                  ],
                ),
              ),
            ),
          );
      }
    );
  }
}
