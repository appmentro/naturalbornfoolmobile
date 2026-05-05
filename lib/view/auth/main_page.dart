import 'dart:io' show Platform, exit;
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:naturalbornfoolmobile/controller/auth/apple_auth_controller.dart';
import 'package:naturalbornfoolmobile/controller/auth/google_auth_controller.dart';
import 'package:naturalbornfoolmobile/view/auth/privacy_screen.dart';
import 'package:naturalbornfoolmobile/view/settings/terms_and_conditions.dart';
import '../../common_functions/common_imports.dart';
import '../../theme/styles_manager.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// SignInButton ----
void showTermsDialog(BuildContext context, bool termsandPrivacy) {
  showDialog(
    context: context,
    builder: (BuildContext context) => showDialogT(context, termsandPrivacy),
  );
}

Widget showDialogT(BuildContext context, bool termsandPrivacy) {
  return Dialog(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
    ), //this right here
    child: SizedBox(
      height: 280,
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              NPlaceholderStrings.tearmsCondition,
              style: getMediumStyle(
                color: Colors.black,
                fontSize: MyFonts.size18,
              ),
            ),
            const SizedBox(height: 20.0),
            Column(
              children: [
                Text(
                  NPlaceholderStrings.acceptTearmsCondition,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w400),
                  textAlign: TextAlign.center,
                ),
                TextButton(
                  onPressed: () {
                    if (termsandPrivacy) {
                      Navigator.pop(context);
                      Get.toNamed(Routes.privacypolicyRoute);
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    NPlaceholderStrings.tearmsCondition,
                    style: getRegularStyle(
                      color: Colors.black,
                      fontSize: MyFonts.size12,
                    ),
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () {
                if (termsandPrivacy) {
                  Navigator.pop(context);
                  Get.toNamed(Routes.mobile);
                } else {
                  Navigator.pop(context);
                }
              },
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width * 0.70,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    NButtonLabelStrings.accept,
                    style: getMediumStyle(
                      color: Colors.white,
                      fontSize: MyFonts.size14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _LoginPageState extends State<LoginPage> {
  bool isChecked = false;
  //Controller
  final googleAuthController = Get.put(GoogleAuthController());
  //Apple sigin controller
  final appleAuthController = Get.put(AppleAuthController());
  bool termsandPrivacy = false;

  void showTermsAlert() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Terms & Conditions'),
            content: const Text(
              'You must accept the Terms & Conditions before continuing.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: Colors.white),
        child: Stack(
          children: <Widget>[
            Positioned(
              top: 0.0,
              left: 0.0,
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.1, 0.3, 0.5, 0.7, 0.9],
                    colors: [
                      Colors.black.withOpacity(0.4),
                      Colors.black.withOpacity(0.55),
                      Colors.black.withOpacity(0.7),
                      Colors.black.withOpacity(0.8),
                      Colors.black.withOpacity(1.0),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              child: WillPopScope(
                child: Scaffold(
                  backgroundColor: Colors.white,
                  body: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      const SizedBox(height: 30.0),
                      SizedBox(
                        width: 100,
                        height: 150,
                        child: Image.asset(NImageName.nbfIcon),
                      ),
                      const SizedBox(height: 30.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30.0),
                          onTap: () async {
                            if (!isChecked) {
                              showTermsDialog(context, termsandPrivacy);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(
                              10.0,
                              15.0,
                              10.0,
                              15.0,
                            ),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.0),
                              color: Colors.purple,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Image.asset(
                                  NImageName.callIcon,
                                  height: 25.0,
                                  fit: BoxFit.fitHeight,
                                ),
                                const SizedBox(width: 15.0),
                                Text(
                                  NButtonLabelStrings.continueForMobile,
                                  style: TextStyle(
                                    fontSize: MyFonts.size16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      Text(
                        'We\'ll send OTP for Verification',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.purple,
                          fontSize: MyFonts.size16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 30.0),
                      InkWell(
                        onTap: () async {
                          if (!googleAuthController.isLoading.value) {
                            await googleAuthController.doSignIn();
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(30.0),
                            onTap: () async {
                              if (!googleAuthController.isLoading.value) {
                                await googleAuthController.doSignIn();
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(15.0),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30.0),
                                color: Colors.blueAccent,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: <Widget>[
                                  Image.asset(
                                    NImageName.googleLogin,
                                    height: 25.0,
                                    fit: BoxFit.fitHeight,
                                  ),
                                  const SizedBox(width: 15.0),
                                  Text(
                                    NButtonLabelStrings.continueForGoogle,
                                    style: TextStyle(
                                      fontSize: MyFonts.size16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child:
                            Platform.isIOS
                                ? InkWell(
                                  onTap: () async {
                                    print('Log in With Apple');
                                    if (!appleAuthController.isLoading.value) {
                                      await appleAuthController.doSignIn();
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 15.0,
                                    ),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30.0),
                                      color: Colors.black,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Image.asset(
                                          NImageName.appleLogin,
                                          height: 25.0,
                                          fit: BoxFit.fitHeight,
                                        ),
                                        const SizedBox(width: 12.0),
                                        const Text(
                                          "Sign in with Apple",
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                : const SizedBox.shrink(),
                      ),

                      SizedBox(height: (Platform.isIOS) ? 30 : 10),
                      const Text(
                        "Or",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF3B5998),
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 25),
                      InkWell(
                        onTap: () {
                          Get.toNamed(Routes.loginEmailRoute);
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20.0, 0, 20.0, 0),
                          child: Container(
                            padding: const EdgeInsets.all(15.0),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.0),
                              color: Colors.purple,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Image.asset(
                                  NImageName.callIcon,
                                  height: 25.0,
                                  fit: BoxFit.fitHeight,
                                ),
                                const SizedBox(width: 15.0),
                                Text(
                                  NButtonLabelStrings.logInforEmail,
                                  style: TextStyle(
                                    fontSize: MyFonts.size16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: termsandPrivacy,
                            onChanged: (value) {
                              setState(() {
                                // Toggle the checkbox state
                                termsandPrivacy = value ?? false;
                              });
                            },
                            fillColor: MaterialStateColor.resolveWith(
                              (states) => Colors.purple,
                            ),
                            activeColor: Colors.white,
                            visualDensity: const VisualDensity(
                              horizontal: -4,
                              vertical: -4,
                            ),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                          SizedBox(width: 10),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Terms & Conditions',
                                  style: const TextStyle(
                                    color: Colors.purple,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          // handle terms tap
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder:
                                                  (context) =>
                                                      const TermsAndConditionsPage(),
                                            ),
                                          );
                                        },
                                ),
                                const TextSpan(
                                  text: ' and ',
                                  style: TextStyle(
                                    color: Colors.purple,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: const TextStyle(
                                    color: Colors.purple,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder:
                                                  (context) =>
                                                      const PrivacyNoticePage(),
                                            ),
                                          );
                                        },
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                onWillPop: () async {
                  bool exitStatus = onWillPop();
                  if (exitStatus) {
                    exit(0);
                  }
                  return false;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

onWillPop() {
  return true;
}
