import 'package:anomatrix/features/home/presentation/home.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../widget/custom_texet.dart';

class AddCameraManual extends StatelessWidget {
  const AddCameraManual({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      appBar: customAppBar(
        screenTittle: AppStrings.selectyoursite,
        context: context,
      ),
      body: SafeArea(child: Padding(padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60,),
            CustomTextFeild(hintText: AppStrings.userName),
              SizedBox(height:  10,),
              CustomTextFeild(hintText: AppStrings.password,isPassword: true,),
              SizedBox(height:  10,),
              CustomTextFeild(hintText: AppStrings.port , keyboardType: TextInputType.text,),
              SizedBox(height:  10,),
              CustomTextFeild(hintText: AppStrings.host),
              SizedBox(height:  10,),
              CustomTextFeild(hintText: AppStrings.rtsp),
              SizedBox(height:  10,),
              CustomTextFeild(hintText: AppStrings.enabled),
              SizedBox(height:  10,),
              CustomTextFeild(hintText: AppStrings.cameralocation),
              SizedBox(height:  70,),
              CustomButton(
                 buttonColor: Color(0xFF1D5297),
                  onTap: (){
                PushNavigation().navigation(context: context, screen: Home());

              }, buttonText: AppStrings.addCamera, width: 700),
              SizedBox(height:  20,),
              CustomButton(
                buttonColor:Color(0xFF1D5297).withOpacity(0.2),
                  onTap: (){
                PushNavigation().navigation(context: context, screen: Home());

              }, buttonText: AppStrings.test, width: 700 )
              
            ],
          ),

        ),
      )),
    );
  }
}
