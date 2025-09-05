import 'package:flutter/material.dart';

import 'otp_filed.dart';

class OtpWidget extends StatelessWidget {
  OtpWidget({super.key});

  final TextEditingController otpControllerOne =TextEditingController();
  final TextEditingController otpControllerTwo =TextEditingController();
  final TextEditingController otpControllerThree =TextEditingController();
  final TextEditingController otpControllerFour =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        OtpFiled(otpController: otpControllerOne),
        OtpFiled(otpController: otpControllerTwo),
        OtpFiled(otpController: otpControllerThree),
        OtpFiled(otpController: otpControllerFour),
      ],
    );
  }
}
