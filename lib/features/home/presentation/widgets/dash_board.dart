
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import 'dasboard_widget.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
    );
  }
}
