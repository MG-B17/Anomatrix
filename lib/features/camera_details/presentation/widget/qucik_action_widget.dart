import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';

class QuickActionWidget extends StatefulWidget {
  const QuickActionWidget({super.key,required this.text,required this.onTap,required this.icon});

  final String text;
  final void Function()? onTap;
  final IconData icon ;

  @override
  State<QuickActionWidget> createState() => _QuickActionWidgetState();
}

class _QuickActionWidgetState extends State<QuickActionWidget> {
   bool selected =false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        setState(() {
          selected=!selected;
        });
      },
      child: Container(
        width:160.w ,
        height:114.h,
        decoration: BoxDecoration(
            color:selected?ColorManager.selectedContainerColor:ColorManager.containerColor,
            borderRadius: BorderRadius.circular(10.r)
        ),
        child: Column(
          spacing: 10.h,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
             widget.icon,
              color:selected? ColorManager.strokeContainerColor:ColorManager.textColor,
              size: 46.sp,
              weight: 46.w,
            ),
            Text(
              widget.text,
              style: TextStyle(
                  color:selected? ColorManager.strokeContainerColor:ColorManager.textColor,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold
              ),
            )
          ],
        ),
      ),
    );
  }
}
