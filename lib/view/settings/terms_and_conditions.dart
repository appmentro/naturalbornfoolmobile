import '../../common_functions/common_imports.dart';
import '../../constants/strings/message_strings.dart';
import '../../widget/testwidget/app_text.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.termas$Condit,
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
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  NMessageStrings.termsandconditionsSubTitle,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Interpretation and Definitions",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                NMText("Interpretation",
                    fontSize: MyFonts.size18, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle1,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                NMText("Definitions",
                    fontSize: MyFonts.size18, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  "For the purposes of these Terms and Conditions:",
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle2,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Acknowledgment",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle3,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("User Accounts",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle4,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Content",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Your Right to Post Content",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle5,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Content Restrictions",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle9,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Content Restrictions",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle10,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Copyright Policy",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Intellectual Property Infringement",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle11,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("DMCA Notice and DMCA Procedure for Copyright Infringement Claims",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle12,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Intellectual Property",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle13,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Links to Other Websites",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle14,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Termination",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle6,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Limitation of Liability",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle7,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("\"AS IS\" and \"AS AVAILABLE\" Disclaimer",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle8,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Governing Law",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle15,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Disputes Resolution",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle16,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("For European Union (EU) Users",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle17,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("United States Legal Compliance",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle18,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Severability and Waiver",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Severability",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle19,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Waiver",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle20,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Translation Interpretation",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle21,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Changes to These Terms and Conditions",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle22,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText("Contact Us",
                    fontSize: MyFonts.size20, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.termsandconditionsSubTitle23,
                  style: GoogleFonts.poppins(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
