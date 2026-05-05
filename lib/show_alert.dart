import 'package:flutter/material.dart';
import 'package:naturalbornfoolmobile/common_functions/common_imports.dart';

class NMALertMessaging {
  static showSnackBarSuceesMessage(BuildContext context, String message, int? duration) {
    Get.snackbar("Success!", message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: duration ?? 2));
    ;
  }
}
