import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/color/color_manager.dart';

class OtpFiled extends StatelessWidget {
  const OtpFiled({super.key,required this.otpController});

  final TextEditingController otpController ;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:50.w ,
      height: 44.h,
      child: TextFormField(
        controller: otpController,
        onChanged:(value){
          if(value.length==1){
            FocusScope.of(context).nextFocus();
          }
        },
        textAlign: TextAlign.center,
        decoration: InputDecoration(
            fillColor: ColorManager.textFormFillColor,
            filled: true,
            focusColor: ColorManager.textFormStrokeColor,
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: ColorManager.textFormStrokeColor)
            ),
            border: OutlineInputBorder()
        ),
        style: TextStyle(
            color: ColorManager.textColor,
            fontSize: 14.sp,
            fontWeight: FontWeight.bold
        ),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly
        ],
        keyboardType: TextInputType.number,
      ),
    );
  }
}
