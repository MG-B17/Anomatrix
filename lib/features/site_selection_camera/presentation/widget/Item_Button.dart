import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class SiteListItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isSelected;

  const SiteListItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isSelected = false,

  });

  @override
  Widget build(BuildContext context) {

    final Border? border = isSelected
        ? Border.all(color: ColorManager.strokeContainerColor, width: 2.w)
        : null;
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 10.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
          decoration: BoxDecoration(
            color:  ColorManager.containerColor,
            border: border,

            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: ColorManager.textColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style:TextStyle(
                  color: Colors.white70,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
