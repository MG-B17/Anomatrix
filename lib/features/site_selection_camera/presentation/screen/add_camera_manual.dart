import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/core/utils/widgets/error_dialog.dart';
import 'package:anomatrix/features/home/presentation/home.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/controller/cubit.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/controller/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anomatrix/core/di/di.dart'as di;
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/loading_widget.dart';
import '../widget/custom_texet.dart';

class AddCameraManual extends StatelessWidget {
    AddCameraManual({super.key});

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController portController = TextEditingController();
  final TextEditingController hostController = TextEditingController();
  final TextEditingController rtspController = TextEditingController();
  final TextEditingController enabledController = TextEditingController();
  final TextEditingController cameraLocationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>di.sl<SiteSelectionCubit>(),
      child: BlocConsumer<SiteSelectionCubit,SiteSelectioStates>(
        listener:(context,state){
          if(state is AddCameraSuccessful){
            showDialog(context: context, builder:(context)=>AppDialog(errorMessage: "Camera Added Successful",icon: Icons.done,iconColor: ColorManager.green,));
            PushNavigationAndRemove().navigation(context: context, screen:Home());
          }
        },
        builder:(context,state){
          return Scaffold(
            backgroundColor: ColorManager.primaryColor,
            appBar: customAppBar(
              screenTittle: AppStrings.selectyoursite,
              context: context,
            ),
            body: SafeArea(child: Padding(padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(top:20.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 12.h,
                    children: [
                      SiteSelectionFormFiled(
                        hintText: AppStrings.userName,
                        controller: userNameController,
                      ),
                      SiteSelectionFormFiled(
                        hintText: AppStrings.password,
                        isPassword: true,
                        controller: passwordController,
                      ),
                      SiteSelectionFormFiled(
                        hintText: AppStrings.port,
                        keyboardType: TextInputType.number,
                        controller: portController,
                      ),
                      SiteSelectionFormFiled(
                        hintText: AppStrings.host,
                        controller: hostController,
                      ),
                      SiteSelectionFormFiled(
                        hintText: AppStrings.rtsp,
                        controller: rtspController,
                      ),
                      SiteSelectionFormFiled(
                        hintText: AppStrings.enabled,
                        controller: enabledController,
                      ),
                      SiteSelectionFormFiled(
                        hintText: AppStrings.cameralocation,
                        controller: cameraLocationController,
                      ),
                      state is LoadingAddCamera?LoadingWidget():  CustomButton(
                          buttonColor: Color(0xFF1D5297),
                          onTap: (){
                            if(rtspController.text.isNotEmpty){
                              SiteSelectionCubit.get(context).addCamera(
                                  host:hostController.text ,
                                  port: 0,
                                  userName: userNameController.text,
                                  password: passwordController.text,
                                  rtspPath: rtspController.text,
                                  cameraLocation: cameraLocationController.text,
                                  enabled: true
                              );
                            }
                          }, buttonText: AppStrings.addCamera, width: double.infinity),
                      CustomButton(
                          buttonColor:Color(0xFF1D5297),
                          onTap: (){}, buttonText: AppStrings.test, width: double.infinity)
                    ],
                  ),
                ),

              ),
            )),
          );
        },
      ),
    );
  }
}
