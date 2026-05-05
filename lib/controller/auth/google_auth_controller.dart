import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/services/auth/google_signin_service.dart';
import 'package:naturalbornfoolmobile/services/auth/store_user_data_service.dart';

class GoogleAuthController extends GetxController {
  var isLoading = false.obs;

  toggleLoading() {
    (isLoading.value) ? isLoading(false) : isLoading(true);
  }

  Future<DocumentSnapshot> getUserDocumentWithRetry(
    String uid, {
    int retries = 3,
  }) async {
    for (int attempt = 0; attempt < retries; attempt++) {
      try {
        return await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .get();
      } catch (e) {
        if (e.toString().contains('unavailable') && attempt < retries - 1) {
          await Future.delayed(
            Duration(seconds: 2),
          ); // Exponential backoff recommended
          continue;
        } else {
          rethrow;
        }
      }
    }
    throw Exception("Unable to fetch user document after $retries attempts");
  }
  Future<void> doSignIn() async {
  try {
    isLoading(true);

    final UserCredential? googleCred = await signInWithGoogle();

    // If user cancelled login
    if (googleCred == null) {
      isLoading(false);
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      isLoading(false);
      return;
    }

    DocumentSnapshot userdoc = await getUserDocumentWithRetry(user.uid);

    final isNewUser = googleCred.additionalUserInfo?.isNewUser ?? false;

    if (isNewUser || !userdoc.exists) {
      final storeDataStatus = await storeUserData(
        googleCred.additionalUserInfo?.profile?["given_name"],
        googleCred.user?.email,
        googleCred.user?.phoneNumber,
        "",
        googleCred.user?.photoURL,
        googleCred.user!.uid,
      );

      if (storeDataStatus) {
        Get.toNamed('/home');
      }
    } else {
      Get.toNamed('/home');
    }

  } catch (e) {
    print("Google sign-in error: $e");
  } finally {
    isLoading(false);
  }
}

 
}
