import 'package:anomatrix/anomatrix.dart';
import 'package:anomatrix/core/di/di.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/core/helper/local_data_helper/cache_helper.dart';
import 'package:anomatrix/core/helper/local_data_helper/local_data_keys.dart';
import 'package:anomatrix/core/utils/variable/variables.dart';
import 'package:anomatrix/features/auth/login/presentation/screen/login.dart';
import 'package:anomatrix/features/full_video_detection/data/remote_data/upload_video_remote_data.dart';
import 'package:anomatrix/features/home/presentation/home.dart';
import 'package:anomatrix/features/onboarding/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'config/bloc_observer.dart';

void main()async{
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  DioHelper.initialDio();

  UploadVideoRemoteData.initialDio();
  await init();
  Bloc.observer = MyBlocObserver();

  await checkScreen();

  runApp(const Anomatrix());
}



Future<void> checkScreen()async{
  Variables.token = await CacheHelper.getData(key: LocalDataKeys.token)??"";
  Variables.userSawOnboarding = await CacheHelper.getData(key: LocalDataKeys.onboarding)??false;

  if(Variables.token!=""){
    Variables.screen= Home();
  }else if (Variables.token ==""&& Variables.userSawOnboarding){
    Variables.screen= Login();
  }else{
    Variables.screen =Onboarding();
  }
  FlutterNativeSplash.remove();
}
