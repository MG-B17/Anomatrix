import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdownWidget extends StatelessWidget {
  final String hintText;
  final List<String> items;
  final String? value;
  final void Function(String?)? onChanged;

  const CustomDropdownWidget({
    super.key,
    required this.hintText,
    required this.items,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding:EdgeInsets.symmetric(vertical: 15.h),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            color: ColorManager.containerColor,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            items:
                items.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: TextStyle(color: ColorManager.textColor),
                    ),
                  );
                }).toList(),
            onChanged: onChanged,
            isExpanded: true,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.white70, fontSize: 16.sp),
            ),
            icon:  Icon(Icons.arrow_drop_down, color: Colors.white70),
            dropdownColor: ColorManager.containerColor,
            hint: Text(
              hintText,
              style: TextStyle(
                color: ColorManager.textColor,
                fontSize: 16.sp
              ),
            ),
            style:  TextStyle(color: ColorManager.textColor, fontSize: 16.sp),
          ),
        ),
      ),
    );
  }
}
