import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/main.dart';

Future<bool> storeUserData(
    userName, email, phoneNumber, dateOfBirth, profilePic, userId) async {
  final newUserName = "@$userName";
  // ignore: unnecessary_null_comparison
  var newProfilePic = (profilePic == null) ? "" : profilePic;
  await Firebase.initializeApp();
  // ignore: unused_local_variable
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  // Create a CollectionReference called users that references the firestore collection
  CollectionReference users = FirebaseFirestore.instance.collection('users');

  try {
    // ignore: unused_local_variable
    final userAddStatus = await users.doc(userId).set({
      'userName': newUserName,
      'email': email,
      'phoneNumber': phoneNumber,
      'dateOfBirth': dateOfBirth,
      'profilePic': newProfilePic,
      "userId": userId
    });
    box.write("userId", userId);
    return true;
  } catch (e) {
    Get.snackbar(
      "Oops",
      "Unable to add user data",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return false;
  }
}
