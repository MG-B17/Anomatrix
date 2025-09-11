import 'dart:developer';
import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/widgets/error_dialog.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/features/auth/controller/auth_cubit.dart';
import 'package:anomatrix/features/auth/controller/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
     return BlocConsumer<AuthCubit,AuthStates>(
       listener:(context,state){
         if(state is RestPasswordSuccessful){
           showDialog(context: context, builder:(context)=>AppDialog(errorMessage:state.message,iconColor:ColorManager.green,icon:Icons.done,));
           _emailController.clear();
         }else if(state is  RestPasswordFail){
           showDialog(context: context, builder:(context)=>AppDialog(errorMessage:state.errorMessage,));
         }
       },
       builder:(context,state){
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
                         state is LoadingRestPassword?LoadingWidget():CustomButton(
                           width: 300.w,
                           onTap: () {
                             if (_formKey.currentState!.validate()) {
                               log(AppStrings.send);
                               AuthCubit.get(context).resetPassword(email: _emailController.text);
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
       },

     );
  }
}
