import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import 'camera_setup.dart';

class ScanSite extends StatefulWidget {
  const ScanSite({super.key});

  @override
  State<ScanSite> createState() => _ScanSiteState();
}

class _ScanSiteState extends State<ScanSite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      appBar: customAppBar(
        screenTittle: AppStrings.selectyoursite,
        context: context,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              Lottie.asset('assets/images/scan.json', width: 400, height: 200),
              SizedBox(height: 40),
              Text(
                "Scanning your Network For Camera",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorManager.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12),
              Text(
                "This may take a few moments",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorManager.textColor.withOpacity(0.7),
                  fontSize: 16,
                ),
              ),
              Spacer(),
              Spacer(),
              CustomButton(
                buttonColor: Color(0xFF1D5297),
                onTap: () {
                  PushNavigation().navigation(
                    context: context,
                    screen: CameraSetup(),
                  );
                },
                buttonText: AppStrings.cancel,
                width: 900,

              ),
            ],
          ),
        ),
      ),
    );
  }
}
