import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/services/auth/mail_signin_service.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;

  doLogin(email, password) async {
    isLoading(true);
    await loginWithEmailAndPassword(email, password);
    isLoading(false);
  }
}
