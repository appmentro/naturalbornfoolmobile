import 'package:intl/intl.dart';
import 'package:flutter/cupertino.dart';
import '../../common_functions/common_imports.dart';

// ignore: must_be_immutable
class MobileLoginPage extends StatefulWidget {
  const MobileLoginPage({Key? key}) : super(key: key);

  @override
  State<MobileLoginPage> createState() => _MobileLoginPageState();
}

class _MobileLoginPageState extends State<MobileLoginPage> {
  String phoneNumber = '';
  String phoneIsoCode = "+1";
  String initialCountry = 'US';
  PhoneNumber number = PhoneNumber(isoCode: 'US');
  String dateofbirth = "";
  final TextEditingController controller = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
//Controller
    final mobileAuthController = Get.put(MobileAuthController());
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    getUserIdStatus(val) async {
      QuerySnapshot userData = await usercollection.where('userName', isEqualTo: val).get();
      return userData.size;
    }

    DateTime date = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(date);

    return Obx(
      () => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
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
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  backgroundColor: Colors.white,
                  elevation: 0.0,
                ),
                body: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    SizedBox(
                      width: 100,
                      height: 150,
                      child: Image.asset(NImageName.nbfIcon),
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200]!.withOpacity(0.5),
                                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                              ),
                              child: TextFormField(
                                validator: (val) {
                                  if (val!.isEmpty) {
                                    return NPlaceholderStrings.usernameEmpty;
                                  }
                                },
                                cursorColor: NAppColors.purple,
                                controller: usernameController,
                                style: TextStyle(
                                  color: NAppColors.purple,
                                  fontSize: MyFonts.size16,
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(left: 20.0),
                                  hintText: NLabelStrings.username,
                                  hintStyle: TextStyle(
                                    color: NAppColors.purple,
                                    fontSize: MyFonts.size16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200]!.withOpacity(0.5),
                                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                              ),
                              child: TextFormField(
                                validator: (val) => val!.isEmpty ? NPlaceholderStrings.email : null,
                                cursorColor: NAppColors.purple,
                                controller: emailController,
                                style: TextStyle(
                                  color: NAppColors.purple,
                                  fontSize: MyFonts.size16,
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(left: 20.0),
                                  hintText: NLabelStrings.email,
                                  hintStyle: TextStyle(
                                    color: NAppColors.purple,
                                    fontSize: MyFonts.size16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Container(
                              padding: const EdgeInsets.only(left: 10.0),
                              decoration: BoxDecoration(
                                color: Colors.grey[200]!.withOpacity(0.5),
                                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                              ),
                              child: InternationalPhoneNumberInput(
                                selectorConfig: const SelectorConfig(
                                  selectorType: PhoneInputSelectorType.DIALOG,
                                ),
                                onInputChanged: (value) {
                                  phoneNumber = value.phoneNumber.toString();
                                  // print("my phone $phoneNumber");
                                },
                                textStyle: TextStyle(
                                  color: NAppColors.purple,
                                  // color: Colors.white,
                                  fontSize: MyFonts.size16,
                                  fontWeight: FontWeight.w500,
                                ),
                                // autoValidate: false,
                                selectorTextStyle: TextStyle(
                                  color: NAppColors.purple,
                                  fontSize: MyFonts.size16,
                                  fontWeight: FontWeight.w500,
                                ),
                                initialValue: number,
                                textFieldController: controller,
                                inputBorder: InputBorder.none,
                                inputDecoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(
                                    left: 20.0,
                                    bottom: 15.0,
                                  ),
                                  hintText: NPlaceholderStrings.mobile,
                                  hintStyle: TextStyle(
                                    color: NAppColors.purple,
                                    fontSize: MyFonts.size16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                          // SizedBox(height: 20.0),
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200]!.withOpacity(0.5),
                                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                              ),
                              child: TextFormField(
                                validator: (val) =>
                                    val!.length < 6 ? NPlaceholderStrings.password : null,
                                cursorColor: NAppColors.purple,
                                controller: passwordController,
                                style: TextStyle(
                                  color: NAppColors.purple,
                                  fontSize: MyFonts.size16,
                                  fontWeight: FontWeight.w500,
                                ),
                                obscureText: true,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(left: 20.0),
                                  hintText: NLabelStrings.password,
                                  hintStyle: TextStyle(
                                    color: NAppColors.purple,
                                    fontSize: MyFonts.size16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200]!.withOpacity(0.5),
                                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                              ),
                              child: TextFormField(
                                validator: (val) {
                                  if (val == passwordController.text) {
                                    return null;
                                  } else {
                                    return NPlaceholderStrings.passwordNotMatch;
                                  }
                                },
                                cursorColor: NAppColors.purple,
                                controller: confirmPasswordController,
                                style: TextStyle(
                                  color: NAppColors.purple,
                                  fontSize: MyFonts.size16,
                                  fontWeight: FontWeight.w500,
                                ),
                                obscureText: true,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(left: 20.0),
                                  hintText: NPlaceholderStrings.confirmPassword,
                                  hintStyle: TextStyle(
                                    color: NAppColors.purple,
                                    fontSize: MyFonts.size16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                            child: InkWell(
                                onTap: () async {
                                  DateTime? selectedDate =
                                      await showPlatformDatePicker(context: context);
                                  setState(() {
                                    setState(() {
                                      dateofbirth = selectedDate.toString();
                                    });
                                  });
                                },
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(20.0),
                                ),
                                child: Container(
                                  height: 48.0,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200]!.withOpacity(0.5),
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(20.0),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0), // Adjust padding as needed
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          (dateofbirth == "")
                                              ? NPlaceholderStrings.dob
                                              : dateofbirth.split(' ')[0],
                                          style: GoogleFonts.poppins(
                                            color: NAppColors.purple,
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                          ),
                          const SizedBox(height: 40.0),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(30.0),
                              onTap: () async {
                                var username = usernameController.text;
                                var email = emailController.text;
                                var password = passwordController.text;
                                var confirmPassword = confirmPasswordController.text;
                                var date = dateofbirth;

                                if (mobileAuthController.isLoading.value == false) {
                                  int len = await getUserIdStatus(username);

                                  if (_formKey.currentState!.validate()) {
                                    if (len > 0) {
                                      Get.snackbar(
                                        "Oops",
                                        "Username already exist!",
                                        snackPosition: SnackPosition.BOTTOM,
                                        backgroundColor: Colors.red,
                                        colorText: Colors.white,
                                      );
                                    } else {
                                      mobileAuthController.submitForm(
                                        username,
                                        email,
                                        phoneNumber,
                                        password,
                                        confirmPassword,
                                        date,
                                      );
                                    }
                                  }
                                }
                              },
                              child: Container(
                                height: 50.0,
                                width: double.infinity,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.0),
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.bottomRight,
                                    stops: const [0.1, 0.5, 0.9],
                                    colors: [
                                      Colors.purple[300]!.withOpacity(0.8),
                                      Colors.purple[500]!.withOpacity(0.8),
                                      Colors.purple[800]!.withOpacity(0.8),
                                    ],
                                  ),
                                ),
                                child: (!mobileAuthController.isLoading.value)
                                    ? Text(
                                        NPlaceholderStrings.sendOtp,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: MyFonts.size16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    : const Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
