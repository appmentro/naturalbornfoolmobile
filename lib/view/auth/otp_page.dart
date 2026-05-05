import '../../common_functions/common_imports.dart';
import 'package:get_storage/get_storage.dart';

final box = GetStorage();

// ignore: must_be_immutable
class OtpPage extends StatelessWidget {
  const OtpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //Controller
    final otpController = Get.put(OTPController());
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 2.0,
          title: Text(
            NNavigationTitleStrings.verifyOTP,
            style: TextStyle(color: Colors.black, fontSize: MyFonts.size20),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),

                SizedBox(
                  width: 120,
                  height: 120,
                  child: Image.asset(NImageName.nbfIcon),
                ),

                const SizedBox(height: 40),
                const Text(
                  NLabelStrings.verification,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: MediaQuery.of(context).size.width - 30,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: Colors.purple.shade600,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                      Text(
                        NPlaceholderStrings.verificationCode,
                        style: TextStyle(
                          fontSize: MyFonts.size18,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: Colors.purple.shade600,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                //OTP Field
                otpField(context),

                const SizedBox(height: 40),

                Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        const TextSpan(
                          text: NPlaceholderStrings.sendOtpAgain,
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        TextSpan(
                          text: "00:${otpController.start.value}",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: " sec ",
                          style: TextStyle(
                            fontSize: MyFonts.size16,
                            color: Colors.purple,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                InkWell(
                  onTap: () async {
                    await registerUser(Get.arguments[NMParameters.phoneNumber]);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 15,
                    ),
                    child: Text(
                      otpController.resendOtpText.value,
                      style: TextStyle(
                        color:
                            !otpController.buttonEnabled.value
                                ? Colors.black54
                                : Colors.purple,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                InkWell(
                  onTap: () async {
                    final box = GetStorage();

                    if (otpController.otpText.isEmpty) {
                      Get.snackbar("Error", "Please enter OTP");
                      return;
                    }

                    final verificationId = box.read(
                      NMParameters.verificationId,
                    );

                    final verifyStatus = await verifyPhone(
                      verificationId,
                      otpController.otpText,
                    );

                    if (verifyStatus != false) {
                      otpController.saveData(
                        Get.arguments[NMParameters.userName],
                        Get.arguments[NMParameters.email],
                        Get.arguments[NMParameters.phoneNumber],
                        Get.arguments[NMParameters.dateFormat],
                        Get.arguments[NMParameters.userId],
                      );
                    }
                  },
                  child: Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width - 60,
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        NButtonLabelStrings.done,
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
