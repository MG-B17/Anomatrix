import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/color/color_manager.dart';

class AboutSentinelAi extends StatelessWidget {
  const AboutSentinelAi({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12.h,horizontal: 12.w),
      decoration: BoxDecoration(
        color: ColorManager.containerColor,
        borderRadius: BorderRadius.circular(17.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.h,
        children: [
          Text(
            '  About Sentinel AI',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Sentinel AI is an advanced security system leveraging AI to provide real-time monitoring, intelligent alerts, and comprehensive surveillance for your home or business. Our mission is to provide peace of mind through cutting-edge technology.',
            textAlign: TextAlign.start,
            style: TextStyle(
              color: ColorManager.textColor,
              fontWeight: FontWeight.bold,
              height: 1.2.h,
            ),
          ),
          Center(
            child: Text(
              '© 2025 Sentinel AI. All rights reserved\nVersion 2.1.0',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[500],
                fontWeight: FontWeight.bold,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),

    );
  }
}
