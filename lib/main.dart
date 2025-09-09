import 'package:anomatrix/anomatrix.dart';
import 'package:anomatrix/core/di/di.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'config/bloc_observer.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initialDio();
  await init();
  Bloc.observer = MyBlocObserver();
  runApp(const Anomatrix());
}




