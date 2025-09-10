import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
import 'package:anomatrix/features/profile/presentation/controller/state.dart';
import 'package:anomatrix/features/profile/presentation/screen/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/color/color_manager.dart';

class ProfileInfoWidget extends StatelessWidget {
  const ProfileInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit,ProfileStates>(
      listener:(context,state){} ,
      builder:(context,state){
        if(state is LoadingGetProfileData){
          return LoadingWidget();
        }
        else{
          return InkWell(
            onTap:(){
              PushNavigation().navigation(context: context, screen:Profile());
            },
            child:state is GetProfileDataSuccess? Row(
              spacing: 10.w,
              children: [
                Container(
                  width:67.w ,
                  height:59.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCIyTZVXyb90oYHRiiX6YkNUc0CnzGwWjI3Q&s",
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.userData.name??"",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: ColorManager.textColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      Text(
                        state.userData.email??"",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: ColorManager.greyColor,
                            fontSize: 12.sp
                        ),
                      )
                    ],
                  ),
                )
              ],
            ):SizedBox.shrink(),
          );
        }
      } ,
    );
  }
}
