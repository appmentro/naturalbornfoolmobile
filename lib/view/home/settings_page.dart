import 'dart:io';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:naturalbornfoolmobile/services/settings/clear_cache_service.dart';
import '../../common_functions/common_imports.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController passwordController = new TextEditingController();

  getMyInfoFromSharedPreference() async {
    late String myUserName;
    late String myEmail;

    DocumentSnapshot userdoc =
        await usercollection.doc(FirebaseAuth.instance.currentUser!.uid).get();

    myUserName = FirebaseAuth.instance.currentUser!.uid;
    myEmail = (userdoc.data() as dynamic)[NMParameters.email];

    FirebaseAuth.instance.currentUser?.delete();
    Get.offAllNamed(Routes.login);
    return FirebaseFirestore.instance.collection(NMParameters.users).doc(myUserName).delete();
  }

  reAuthenticateUser() async {
    try {
      String password = passwordController.text.trim();
      DocumentSnapshot userdoc =
          await usercollection.doc(FirebaseAuth.instance.currentUser!.uid).get();
      String email = (userdoc.data() as dynamic)[NMParameters.email];
      AuthCredential credentials = EmailAuthProvider.credential(email: email, password: password);
      var result =
          await FirebaseAuth.instance.currentUser?.reauthenticateWithCredential(credentials);
      getMyInfoFromSharedPreference();

      await FirebaseAuth.instance.currentUser?.delete();
      return true;
    } catch (e) {
      print(e.toString());
      Get.snackbar(
        "Oops",
        'The password is incorrect.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return null;
    }
  }

  showPasswordPopup(BuildContext context) {
    // set up the buttons
    Widget continueButton = TextButton(
      child: const Text("Submit"),
      // Get.offAllNamed('/login');
      onPressed: () {
        // Get.offAllNamed('/login');
        reAuthenticateUser();
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text("Enter your password"),
      content: TextField(
        controller: passwordController,
        obscureText: true,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Password',
          hintText: 'Enter Password',
        ),
      ),
      actions: [
        continueButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  showAlertDialog(BuildContext context) {
    // set up the buttons
    Widget cancelButton = TextButton(
      child: const Text(NPlaceholderStrings.noB),
      onPressed: () {
        Navigator.pop(context);
      },
    );
    Widget continueButton = TextButton(
      child: const Text(NPlaceholderStrings.yesB),
      onPressed: () {
        if (FirebaseAuth.instance.currentUser!.providerData[0].providerId == 'password') {
          Navigator.pop(context);
          showPasswordPopup(context);
        } else {
          getMyInfoFromSharedPreference();
        }
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text("Inform"),
      content: const Text("Are you sure, You want to delete your account?"),
      actions: [
        continueButton,
        cancelButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var email = Get.parameters[NMParameters.email];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          NNavigationTitleStrings.privacyAndSettings,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: MyFonts.size20,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Account",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.privacySafety);
                },
                child: const ChipsButton(
                  title: "Privacy and Safety",
                ),
              ),
              const SizedBox(
                height: 10.0,
              ),
              Text(
                "About",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                // onTap: () => Get.toNamed('/terms-cond'),
                onTap: () {
                  // call this method
                  showAlertDialog(context);
                },
                child: const ChipsButton(
                  title: "Delete Account",
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () => Get.toNamed(Routes.termsCond),
                child: const ChipsButton(
                  title: "Terms of Use",
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.privacypolicyRoute);
                },
                child: const ChipsButton(
                  title: "Privacy Policy",
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.copyrightPolicy);
                },
                child: const ChipsButton(
                  title: "Copyright Policy",
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () {
                  reportProblem(email.toString());
                },
                child: const ChipsButton(
                  title: "Report a Problem",
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () {
                  Get.snackbar(
                    "Clearing...",
                    "Clearing Cache",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                  deleteCacheDir();
                  if (Platform.isIOS) {
                    exit(0);
                  } else {
                    SystemNavigator.pop();
                  }
                },
                child: const ChipsButton(
                  title: "Clear Cache",
                ),
              ),
              const SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () async {
                  try {
                    // Initialize GoogleSignIn
                    GoogleSignIn googleSignIn = GoogleSignIn();

                    // Sign out from Google Sign-In
                    // await googleSignIn.disconnect();
                    await googleSignIn.signOut();

                    // Sign out from Firebase Authentication
                    await FirebaseAuth.instance.signOut();

                    // Navigate to the login screen
                    Get.offAllNamed(Routes.login);
                  } catch (e) {
                    // Handle errors, e.g., show a snackbar with the error message
                    Get.snackbar('Error', 'Failed to sign out. Please try again.');
                    print(e); // Print the error to the console for debugging
                  }
                },
                child: const ChipsButton(
                  title: "Log Out",
                ),
              ),
              const SizedBox(
                height: 20.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChipsButton extends StatelessWidget {
  final String title;
  const ChipsButton({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            color: Colors.grey,
            size: 18,
          )
        ],
      ),
    );
  }
}

Future reportProblem(String email) async {
  final Email email = Email(
      body: "NBF user reporting problem",
      subject: "Reporting an issue",
      recipients: ["invictuspublish@gmail.com"]);

  await FlutterEmailSender.send(email);
  Get.snackbar(
    "Success!",
    "You reported your issue, our team will get back to you soon!",
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.green,
    colorText: Colors.white,
    duration: const Duration(seconds: 5),
  );
}
