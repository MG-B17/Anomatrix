import 'package:anomatrix/anomatrix.dart';
import 'package:anomatrix/core/di/di.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:flutter/material.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initialDio();
  await init();
  runApp(const Anomatrix());
}
