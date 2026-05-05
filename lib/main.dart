import 'dart:io';

import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:is_first_run/is_first_run.dart';
import 'package:naturalbornfoolmobile/routes/app_router.dart';
import 'package:naturalbornfoolmobile/view/auth/main_page.dart';
import 'package:naturalbornfoolmobile/view/home/home_page.dart';
import 'package:page_transition/page_transition.dart';
import 'package:get_storage/get_storage.dart';
import 'package:upgrader/upgrader.dart';
import 'images/image_name.dart';
import 'dart:io' show Platform;

final router = NRouter();
bool first = false;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  await Firebase.initializeApp();

  runApp(const MyApp());
}

final box = GetStorage();

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _callFxn();
  }

  _callFxn() async {
    bool firstRun = await IsFirstRun.isFirstRun();
    if (firstRun == true) {
      setState(() {
        Get.toNamed(Routes.login);
        first = true;
      });
    }
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "NBF",
      home: ScreenUtilInit(
        child: AnimatedSplashScreen(
          splash: Image.asset(NImageName.nbfIcon),
          // nextScreen: verify(),
          duration: 3000,
          animationDuration: const Duration(seconds: 3),
          nextScreen: UpgradeAndVerifyScreen(),
          splashTransition: SplashTransition.fadeTransition,
          pageTransitionType: PageTransitionType.rightToLeft,
          splashIconSize: 180,
        ),
      ),
      getPages: router.appRoutes,
    );
  }
}

Future<Widget> verify() async {
  var currentUser = FirebaseAuth.instance.currentUser;

  if (currentUser != null && first == false) {
    return Future.value(const HomePage());
  }
  return Future.value(const LoginPage());
}

class UpgradeAndVerifyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      dialogStyle: UpgradeDialogStyle.cupertino,
      showLater: true,
      showReleaseNotes: false,
      barrierDismissible: true,
      shouldPopScope: () => true,
      upgrader: Upgrader(debugLogging: false, durationUntilAlertAgain: Duration(days: 3)),
      child: FutureBuilder<Widget>(
        future: verify(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          } else if (snapshot.hasData) {
            return snapshot.data as Widget;
          } else {
            return const Scaffold(body: Center(child: Text('An error occurred!')));
          }
        },
      ),
    );
  }
}
