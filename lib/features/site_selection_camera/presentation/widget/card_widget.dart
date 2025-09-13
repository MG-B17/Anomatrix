import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReusableCardWidget extends StatelessWidget {
  final Widget imageWidget;
  final String text;
  final VoidCallback onTap;

  const ReusableCardWidget({
    super.key,
    required this.imageWidget,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 50.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: ColorManager.containerColor,
          borderRadius: BorderRadius.circular(17.r),
          border: Border.all(
            color: ColorManager.strokeContainerColor,
            width: 1.2.w,
          ),
        ),
        child: Column(
          spacing: 10.h,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 45.w,
              height: 45.h,
              child: imageWidget,
            ),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
