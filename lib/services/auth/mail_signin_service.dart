import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_router.dart';

Future registerEmailAndPassword(email, password) async {
  //await Firebase.initializeApp();
  var status = "false";
  try {
    // ignore: unused_local_variable
    UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    status = (userCredential.user as dynamic).uid;
    FirebaseAuth.instance.signOut();
    return status;
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      Get.snackbar(
        "Oops",
        'The password provided is too weak.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else if (e.code == 'email-already-in-use') {
      Get.snackbar(
        "Oops",
        'The account already exists for that email.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
    return status;
  } catch (e) {
    Get.snackbar(
      "Oops",
      'Some unknown error occured.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return status;
  }
}

Future loginWithEmailAndPassword(email, password) async {
  //await Firebase.initializeApp();
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
    print("--Routes.home--${Routes.home}");
    Get.toNamed(Routes.home);
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      Get.snackbar(
        "Oops",
        'No user found for that email.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else if (e.code == 'wrong-password') {
      Get.snackbar(
        "Oops",
        'Wrong password provided for that user.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else if (e.code == 'invalid-credential') {
      Get.snackbar(
        "Oops",
        'Wrong password provided for that user.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
