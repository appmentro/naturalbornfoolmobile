import 'package:naturalbornfoolmobile/main.dart';

import '../../common_functions/common_imports.dart';
import '../../theme/styles_manager.dart';

class PrivacyAndSafety extends StatefulWidget {
  const PrivacyAndSafety({Key? key}) : super(key: key);

  @override
  State<PrivacyAndSafety> createState() => _PrivacyAndSafetyState();
}

class _PrivacyAndSafetyState extends State<PrivacyAndSafety> {
  bool isPrivate = false;

  @override
  void initState() {
    final val = box.read("isPrivate");
    if (val == null) {
      setState(() {
        isPrivate = false;
      });
    } else {
      setState(() {
        isPrivate = val;
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.privacyAndSafety,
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
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.lock_outline_rounded),
                    Text(NPlaceholderStrings.passwordNotMatch,
                        style: getMediumStyle(
                          color: Colors.black,
                          fontSize: MyFonts.size16,
                        )),
                    Switch(
                        value: isPrivate,
                        onChanged: (bool value) {
                          setState(() {
                            isPrivate = !isPrivate;
                            box.write("isPrivate", isPrivate);
                          });
                        }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
