import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/controller/auth/otp_controller.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

Widget otpField(context) {
  final otpController = Get.put(OTPController());

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: OTPTextField(
      length: 6,
      width: MediaQuery.of(context).size.width,
      fieldWidth: 40,
      otpFieldStyle: OtpFieldStyle(
        backgroundColor: Colors.grey.shade200,
        borderColor: Colors.black,
      ),
      style: TextStyle(fontSize: 17, color: Colors.grey.shade900),
      textFieldAlignment: MainAxisAlignment.spaceAround,
      fieldStyle: FieldStyle.underline,
      onChanged: (pin) {
        // print("Completed: ${pin.runtimeType} ");
        otpController.setOtpText(pin);
      },
      onCompleted: (pin) {
        // print("Completed: " + pin);
        otpController.setOtpText(pin);
      },
    ),
  );
}
