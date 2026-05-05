import 'dart:async';

import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/services/auth/store_user_data_service.dart';
import '../../common_functions/common_imports.dart';

class OTPController extends GetxController {

  var resendOtpText = "Request OTP".obs;
  var start = 30.obs;
  var buttonEnabled = false.obs;
  var otpText = "";
  var otpButtonEnabled = true.obs;
  late Timer _timer;

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  changeOtpText(text) {
    resendOtpText(text);
  }

  startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (start.value == 0) {
          buttonEnabled(true);
          timer.cancel();
        } else {
          start = start - 1;
        }
      },
    );
  }

  setOtpText(otp) {
    otpText = otp;
  }

  toggleOtpButton() {
    (otpButtonEnabled.value == true) ? otpButtonEnabled(false) : otpButtonEnabled(true);
  }

  saveData(userName, email, phoneNumber, dateOfBirth, uid) async {
    final storeRes = await storeUserData(
        userName, email, phoneNumber, dateOfBirth, NMParameters.defalutUserProfilePic, uid);

    if (storeRes) {
      Get.offAllNamed(Routes.loginEmailRoute);
    }
  }
}
