import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';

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
      borderRadius: BorderRadius.circular(15.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 50, horizontal: 10),
        decoration: BoxDecoration(
          color: ColorManager.containerColor,
          borderRadius: BorderRadius.circular(30.0),
          border: Border.all(
            color: ColorManager.strokeContainerColor,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 45,
              height: 45,
              child: imageWidget,
            ),
             SizedBox(height: 10),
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
