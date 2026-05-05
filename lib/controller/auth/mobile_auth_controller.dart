import 'package:naturalbornfoolmobile/common_functions/common_imports.dart';
import 'package:naturalbornfoolmobile/services/auth/mail_signin_service.dart';

class MobileAuthController extends GetxController {
  var isLoading = false.obs;

  submitForm(userName, email, phonenumber, password, confirmPassword, dateOfBirth) async {
    isLoading(true);
    final mailStatus = await registerEmailAndPassword(email, password);
     print("---registerMobile--${mailStatus}");
    if (mailStatus != "false") {
      final registerMobile = await registerUser(phonenumber);
      print("---registerMobile--${registerMobile}");

      if (registerMobile != "") {
        Get.offAllNamed(Routes.otp, arguments: {
          NMParameters.verificationId: registerMobile,
          NMParameters.userName: userName,
          NMParameters.email: email,
          NMParameters.phoneNumber: phonenumber,
          NMParameters.dateOfBirth: dateOfBirth,
          NMParameters.userId: mailStatus
        });
      }
    }
    isLoading(false);
  }
}
