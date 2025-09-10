import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InfoList extends StatelessWidget {
  const InfoList({
    super.key,
    required this.icon,
    required this.title,
    this.ShowArrow = false,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool ShowArrow;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.0),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.blueAccent, size: 24),
            ),
            SizedBox(width: 16,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                style: TextStyle(
                  color: ColorManager.textColor,
                  fontWeight:FontWeight.w600,
                  fontSize: 16
                ),),
                SizedBox(height: 4,),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 14,
                  ),
                )
              ],
            ),),
            if(ShowArrow)
              Icon(Icons.arrow_forward_ios,color: Colors.grey,size: 16,),
          ],
        ),
      ),
    );
  }
}
