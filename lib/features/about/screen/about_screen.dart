import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/about/widget/about_sentinel_ai.dart';
import 'package:anomatrix/features/about/widget/frequantly_asked_question.dart';
import 'package:anomatrix/features/about/widget/support_and_contact.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(screenTittle: AppStrings.aboutAndHelp, context: context),
      body: SingleChildScrollView(
        child: ScreenPadding(
          widget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20.h,
            children: [
              AboutSentinelAi(),
              FrequentlyAskedQuestion(),
              SupportAndContact(),
            ],
          ),
        ),
      ),
    );
  }
}
