import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/color/color_manager.dart';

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
    final Color backgroundColor = isSelected
        ? ColorManager.strokeContainerColor.withOpacity(0.25)
        : ColorManager.containerColor;


    final Border? border = isSelected
        ? Border.all(color: ColorManager.strokeContainerColor, width: 2)
        : null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        decoration: BoxDecoration(
          color:  ColorManager.containerColor,
          border: border,

          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: ColorManager.textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
