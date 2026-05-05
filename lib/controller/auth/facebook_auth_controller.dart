// import 'package:get/get.dart';
// import 'package:naturalbornfool/services/auth/facebook_sigin_service.dart';
// import 'package:naturalbornfool/services/auth/store_user_data_service.dart';

// class FacebookAuthController extends GetxController {
//   var isLoading = false.obs;

//   toggleLoading() {
//     (isLoading.value) ? isLoading(false) : isLoading(true);
//   }

//   doSigin() async {
//     isLoading(true);
//     var facebookAuthCred = await signInWithFacebook();
//     if (facebookAuthCred.additionalUserInfo!.isNewUser) {
//       final storeDataStatus = await storeUserData(
//         facebookAuthCred.additionalUserInfo!.profile!["first_name"],
//         (facebookAuthCred.user!.email != null)
//             ? facebookAuthCred.user!.email
//             : "",
//         (facebookAuthCred.user!.phoneNumber != null)
//             ? facebookAuthCred.user!.phoneNumber
//             : "",
//         "",
//         facebookAuthCred.user!.photoURL,
//         facebookAuthCred.user!.uid,
//       );
//       if (storeDataStatus) {
//         Get.toNamed('/home');
//       }
//     } else {
//       Get.toNamed('/home');
//     }
//   }
// }
