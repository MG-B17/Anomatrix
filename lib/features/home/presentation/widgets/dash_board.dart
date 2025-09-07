
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import 'dasboard_widget.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5.h,
          children: [
            Text(
              AppStrings.dashboard,
              style: TextStyle(
                  color: ColorManager.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DasBoardWidget(percent: "12%", number:"12", tittle:AppStrings.totalAlert),
                DasBoardWidget(percent: "12%", number:"12", tittle:AppStrings.activeCamera),
                DasBoardWidget(percent: "12%", number:"12", tittle:AppStrings.criticalEvents),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
