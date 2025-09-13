import 'package:anomatrix/config/theme/app_theme.dart';
import 'package:anomatrix/core/utils/variable/variables.dart';
import 'package:anomatrix/features/auth/controller/auth_cubit.dart';
import 'package:anomatrix/features/dashboard/presentation/controller/cubit.dart';
import 'package:anomatrix/features/full_video_detection/presentation/controller/cubit.dart';
import 'package:anomatrix/features/full_video_detection/presentation/screen/full_video_detection.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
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
            BlocProvider(create:(context)=>di.sl<AuthCubit>()),
            BlocProvider(create:(context)=>di.sl<ProfileCubit>()),
            BlocProvider(create:(context)=>di.sl<DashboardCubit>()),
            BlocProvider(create:(context)=>di.sl<VideoDetectionCubit>()),
          ],
          child: MaterialApp(
            theme: appTheme,
              debugShowCheckedModeBanner: false,
              home: Variables.screen
          ),
        );
        },
    );
  }
}
