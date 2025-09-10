import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:flutter/material.dart';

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
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: ColorManager.containerColor,
        borderRadius: BorderRadius.circular(12),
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
          hintStyle:  TextStyle(color: Colors.white70, fontSize: 16),
        ),
        icon:  Icon(Icons.arrow_drop_down, color: Colors.white70),
        dropdownColor: ColorManager.containerColor,
        style:  TextStyle(color: ColorManager.textColor, fontSize: 16),
      ),
    );
  }
}
