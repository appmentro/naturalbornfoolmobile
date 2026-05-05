import 'package:naturalbornfoolmobile/constants/strings/message_strings.dart';
import 'package:naturalbornfoolmobile/widget/testwidget/app_text.dart';
import '../../common_functions/common_imports.dart';

class CopyrightPolicy extends StatelessWidget {
  const CopyrightPolicy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.copyrightPolicy,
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
                const SizedBox(
                  height: 10.0,
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText(NMessageStrings.intellectual,
                    fontSize: MyFonts.size22, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.intellectualRight,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText(NMessageStrings.dMCANotice,
                    fontSize: MyFonts.size22, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.notificationPursuant,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
                NMText('Intellectual Property',
                    fontSize: MyFonts.size22, color: Colors.black, fontWeight: FontWeight.w700),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  NMessageStrings.serviceOriginal,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(
                  height: 12.0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
