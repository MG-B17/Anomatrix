import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/color/color_manager.dart';
import 'info_list.dart';

class SupportAndContact extends StatelessWidget {
  const SupportAndContact({super.key});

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
        children: [
          Text(
            'Support & Contact',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10.h,),
          InfoList(
            icon: Icons.email_outlined,
            title: 'Email Support',
            subtitle:
            'Reach out to our dedicated support team for technical assistance or inquiries',
            showArrow: true,
          ),
          InfoList(
            icon: Icons.call_outlined,
            title: 'Call Us',
            subtitle:
            'Speak directly with a customer service representative during business hours',
            showArrow: true,
          ),
          InfoList(
            icon: Icons.shield_outlined,
            title: 'Privacy Policy',
            subtitle:
            'Understand how we collect, use, and protect your personal data',
            showArrow: true,
          ),
        ],
      ),

    );
  }
}
