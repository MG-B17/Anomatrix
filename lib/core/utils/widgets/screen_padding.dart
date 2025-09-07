import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScreenPadding extends StatelessWidget {
  const ScreenPadding({super.key,required this.widget});
  final Widget widget ;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding:EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.w),
      child: widget,
    );
  }
}
