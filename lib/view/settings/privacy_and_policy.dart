import 'package:naturalbornfoolmobile/constants/strings/message_strings.dart';
import 'package:naturalbornfoolmobile/widget/testwidget/app_text.dart';
import '../../common_functions/common_imports.dart';

class PrivacyAndPolicyPage extends StatelessWidget {
  const PrivacyAndPolicyPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.privacyandPolicy$Condit,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: MyFonts.size20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  NMessageStrings.privacyPolicySubTitle1,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("1. WHAT INFORMATION DO WE COLLECT?",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                NMText("Personal information you disclose to us",
                    fontSize: MyFonts.size18, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.privacyPolicySubTitle2,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                NMText("Information automatically collected",
                    fontSize: MyFonts.size18, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.privacyPolicySubTitle3,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("2. HOW DO WE USE YOUR INFORMATION?",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.privacyPolicySubTitle4,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("3. WILL YOUR INFORMATION BE SHARED WITH ANYONE?",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.privacyPolicySubTitle5,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("4. WHO WILL YOUR INFORMATION BE SHARED WITH?",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.privacyPolicySubTitle6,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("5. DO WE USE COOKIES AND OTHER TRACKING TECHNOLOGIES?",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.privacyPolicySubTitle7,
                  style: GoogleFonts.poppins(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
