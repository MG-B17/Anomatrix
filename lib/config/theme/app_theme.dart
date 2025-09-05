import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';

ThemeData appTheme =ThemeData(
  primaryColor: ColorManager.primaryColor,
  scaffoldBackgroundColor: ColorManager.primaryColor,
  appBarTheme: AppBarTheme(
    backgroundColor: ColorManager.primaryColor,
  ),
  fontFamily: "Geist"
);