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
        if (state is LoadingGetProfileData){
          return Scaffold(
            body: SafeArea(child: LoadingWidget()),
          );
        }else{
          return Scaffold(
            appBar:customAppBar(screenTittle: AppStrings.profile, context: context),
            body: SingleChildScrollView(
              child: Padding(
                padding:EdgeInsets.symmetric(horizontal: 24.w,vertical: 5.h),
                child:state is GetProfileDataSuccess? Column(
                  spacing: 15.h,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ProfileImageAndName(),
                    ProfileForm(
                      rule: state.userData.role,
                      name: state.userData.name,
                      email: state.userData.email,
                      phone:state.userData.phoneNumber,
                      password: "**********",
                      companyAndRegion: state.userData.company,
                      location: state.userData.location,
                    )
                  ],
                ):SizedBox(),
              ),
            ),
          );
        }
      },
    );
  }
}
