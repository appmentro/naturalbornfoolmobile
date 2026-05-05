import 'dart:developer';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';


class FirebaseService {
  // Initialize firebase for app
  static init() async {


    await Firebase.initializeApp(
            options: Platform.isIOS
                ? const FirebaseOptions(
                    apiKey: "AIzaSyCWXikfziWxLNFuRpcc2HASpn0h3xboHyY",
                    iosBundleId: "com.naturalbornfool.nbf",
                    appId: "1:852051100717:android:263ace652871fb870524a4",
                    messagingSenderId: "852051100717",
                    iosClientId:
                        "852051100717-r8pptl0ugmob9l74hkalq25ju2u8b581.apps.googleusercontent.com",
                    projectId: "naturalbornfool-d0c0b")
                : Platform.isAndroid
                    ? const FirebaseOptions(
                        apiKey: "AIzaSyCWXikfziWxLNFuRpcc2HASpn0h3xboHyY",
                        appId: "1:852051100717:android:263ace652871fb870524a4",
                        messagingSenderId: "852051100717",
                        projectId: "naturalbornfool-d0c0b")
                    : null)
        .then((value) {
      log("firebase initialize complete");
    });
  }

  // Function for notificationInit
  static notificationInit() async {
   
  }

  // Handle and stupInteractedMessage notifications
  static Future<void> stupInteractedMessage() async {
   
  }

}




// NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       provisional: false,
//       sound: true,
//     );
//     print('User granted permission: ${settings.authorizationStatus}');

//     if (Platform.isIOS) {
//       String? apnsToken;
//       try {
//         apnsToken = await messaging.getAPNSToken();
//         if (apnsToken == null) {
//           await Future.delayed(const Duration(seconds: 3));
//           apnsToken = await messaging.getAPNSToken();
//           print("after delay apnsToken = $apnsToken");
//         } else {
//           print("apnsToken = $apnsToken");
//         }
//       } catch (exception) {
//         print("exception = $exception");
//       }
//     }