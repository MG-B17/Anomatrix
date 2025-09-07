import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../color/color_manager.dart';

AppBar customAppBar ({required String screenTittle,required context}){
  return AppBar(
    leading: IconButton(
        onPressed: (){
          Navigator.pop(context);
        },
        icon: Icon(
          Icons.arrow_back,
          size: 24.sp,
          color: ColorManager.textColor,
        )),
    title: Text(
      screenTittle,
      style: TextStyle(
          color: ColorManager.textColor,
          fontSize: 20
      ),
    ),
    centerTitle: true,
  );
}
