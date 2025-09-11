import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoList extends StatelessWidget {
  const InfoList({
    super.key,
    required this.icon,
    required this.title,
    this.showArrow = false,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.0.h),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(8.r),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 10.w),
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.blueAccent, size: 24.sp),
            ),
            SizedBox(width: 16.w,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                style: TextStyle(
                  color: ColorManager.textColor,
                  fontWeight:FontWeight.w600,
                  fontSize: 16.sp
                ),),
                SizedBox(height: 4.h,),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 14.sp,
                  ),
                )
              ],
            ),),
            if(showArrow)
              Icon(Icons.arrow_forward_ios,color: Colors.grey,size: 16,),
          ],
        ),
      ),
    );
  }
}
