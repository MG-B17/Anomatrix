import 'dart:async';
import 'package:anomatrix/config/theme/app_theme.dart';
import 'package:anomatrix/features/auth/login/presentation/controller/cubit.dart';
import 'package:anomatrix/features/auth/login/presentation/screen/login.dart';
import 'package:anomatrix/features/auth/reset_password/presentation/screens/reset_password.dart';
import 'package:anomatrix/features/auth/sing_up/presentation/controller/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anomatrix/core/di/di.dart'as di;
import 'package:uni_links/uni_links.dart';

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
            BlocProvider(create:(context)=>di.sl<SingUpCubit>()),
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



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription? _sub;
  String? _deepLinkData;

  @override
  void initState() {
    super.initState();
    _initDeepLinks();
  }

  void _initDeepLinks() {
    _sub = uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        if (uri.host == "resetpassword") {
          final userId = uri.queryParameters["userId"];
          final token = uri.queryParameters["token"];

          setState(() {
            _deepLinkData = "UserId: $userId, Token: $token";
          });

          // هنا تقدر تروح لصفحة Reset Password
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ResetPassword(),
            ),
          );
        }
      }
    }, onError: (err) {
      print("❌ Deep link error: $err");
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Deep Link Example")),
        body: Center(
          child: Text(_deepLinkData ?? "مفيش لينك لسه"),
        ),
      ),
    );
  }
}