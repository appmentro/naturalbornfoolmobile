import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future loginGetData(email) async {
  //await Firebase.initializeApp();

  var collectionId = "";

  FirebaseFirestore firestore = FirebaseFirestore.instance;

  // Create a CollectionReference called users that references the firestore collection
  CollectionReference users = firestore.collection('users');

  try {
    // ignore: unused_local_variable
    final data = await users
        .where("email", isEqualTo: email)
        .get()
        .then((QuerySnapshot value) => {
              // ignore: avoid_function_literals_in_foreach_calls
              value.docs.forEach((element) {
                collectionId = element.reference.id;
              })
            });
    return collectionId;
  } catch (e) {
    Get.snackbar(
      "Oops",
      "Unable to get user data",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return false;
  }
}
