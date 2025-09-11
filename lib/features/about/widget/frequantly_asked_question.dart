import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/color/color_manager.dart';
import 'info_list.dart';

class FrequentlyAskedQuestion extends StatelessWidget {
  const FrequentlyAskedQuestion({super.key});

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
            ' Frequently Asked Questions',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 18.h,
          ),
          InfoList(
            icon: Icons.camera_alt_outlined,
            title: 'How do I set up a new camera?',
            subtitle:
            'Step-by-step guide to adding devices and configuring initial settings',
          ),
          InfoList(
            icon: Icons.sensors,
            title: 'What is motion detection and how does it work?',
            subtitle:
            'Learn about AI-powered activity alerts and how to customize them',
          ),
          InfoList(
            icon: Icons.cloud_download_outlined,
            title:
            'Can I view recordings offline or access cloud storage?',
            subtitle:
            'Details on local backup, cloud backup, and offline access capabilities',
          ),
        ],
      ),

    );
  }
}
