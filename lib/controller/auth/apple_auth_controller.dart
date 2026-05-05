import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/constants/strings/parameter.dart';
import 'package:naturalbornfoolmobile/services/auth/apple_signin_service.dart' as AppleSignInService;

class AppleAuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;

  Future<void> doSignIn() async {
    try {
      isLoading(true);
      print("🍎 Apple login started");

      //await Firebase.initializeApp();

      final UserCredential? appleCred =
          await AppleSignInService.signInWithApple();

      if (appleCred == null || appleCred.user == null) {
        print("❌ Apple login failed");
        return;
      }

      final User user = appleCred.user!;
      print("✅ Apple login success: ${user.uid}");

      /// 🔹 IMPORTANT: Apple gives name ONLY first time
      String name = user.displayName?.trim() ?? "";
      String email = user.email ?? "";
      String phone = user.phoneNumber ?? "";
      String photo =
          (user.photoURL != null && user.photoURL!.isNotEmpty)
              ? user.photoURL!
              : NMParameters.defalutUserProfilePic;

      /// 🔹 Store ONLY non-empty values (don’t overwrite)
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .set({
        "userId": user.uid,
        if (name.isNotEmpty) "name": name,
        if (email.isNotEmpty) "email": email,
        if (phone.isNotEmpty) "phoneNumber": phone,
        "profilePic": photo,
        "dateOfBirth": "",
        "userName": "@${email.split("@").first}",
      }, SetOptions(merge: true));

      Get.offAllNamed('/home');
    } catch (e, s) {
      print("🔥 Apple Login Error: $e");
      print(s);
      Get.snackbar(
        "Login Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }
}