import 'package:anomatrix/config/theme/app_theme.dart';
import 'package:anomatrix/features/auth/login/presentation/controller/cubit.dart';
import 'package:anomatrix/features/auth/login/presentation/screen/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anomatrix/core/di/di.dart'as di;

class Anomatrix extends StatelessWidget {
  const Anomatrix({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_ , child){
        return MultiBlocProvider(
          providers: [
            BlocProvider(create:(context)=>di.sl<LoginCubit>()),
          ],
          child: MaterialApp(
            theme: appTheme,
              debugShowCheckedModeBanner: false,
              home: Login()
          ),
        );
        },
    );
  }
}
