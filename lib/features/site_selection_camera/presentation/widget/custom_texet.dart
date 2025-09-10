import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextFeild extends StatelessWidget {
  final String hintText;
  final TextEditingController?controller;
  final bool isPassword;
  final TextInputType keyboardType;
  const CustomTextFeild({
    super.key,
    required this.hintText,
    this.controller,
    this.isPassword=false,
    this.keyboardType=TextInputType.text

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      style: TextStyle(
        color: ColorManager.textColor,fontSize: 16
      ), decoration: InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Color(0xFFA1A1A1),fontSize: 16),
      fillColor: ColorManager.containerColor,
      filled: true  ,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20.0),
        borderSide: BorderSide.none,
      ),
      contentPadding: EdgeInsets.symmetric(
        vertical: 14.0,
            horizontal: 25,
      )
    ),

    );
  }
}
