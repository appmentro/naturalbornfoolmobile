import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/main.dart';

import '../../constants/strings/parameter.dart';

Future<String?> registerUser(String mobile) async {

  String? verificationIdValue;

  await FirebaseAuth.instance.verifyPhoneNumber(
    phoneNumber: mobile,

    verificationCompleted: (PhoneAuthCredential credential) {},

    verificationFailed: (FirebaseAuthException e) {
      Get.snackbar(
        "Error",
        e.message ?? "Verification failed",
        snackPosition: SnackPosition.BOTTOM,
      );
    },

    codeSent: (String verificationId, int? resendToken) {

      verificationIdValue = verificationId;

      box.write(NMParameters.verificationId, verificationId);

      Get.snackbar(
        "Success",
        "OTP Sent",
        snackPosition: SnackPosition.BOTTOM,
      );
    },

    codeAutoRetrievalTimeout: (String verificationId) {
      verificationIdValue = verificationId;
    },
  );

  return verificationIdValue;
}

Future verifyPhone(String phoneAuthCredential, smsCode) async {
  //await Firebase.initializeApp();
  final phoneCredentials = PhoneAuthProvider.credential(
    verificationId: box.read(NMParameters.verificationId),
    smsCode: smsCode,
  );
  try {
    final credentials = await FirebaseAuth.instance.signInWithCredential(phoneCredentials);

    if (credentials.user != null) {
      return credentials;
    }
    return false;
  } on FirebaseAuthException catch (e) {
    Get.snackbar(
      "Oops",
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return false;
  }
}
