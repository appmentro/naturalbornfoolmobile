import '../../common_functions/common_imports.dart';
import '../../main.dart';

class PushNotificationPage extends StatefulWidget {
  const PushNotificationPage({Key? key}) : super(key: key);

  @override
  State<PushNotificationPage> createState() => _PushNotificationPageState();
}

class _PushNotificationPageState extends State<PushNotificationPage> {
  bool isNotificationAllowed = false;

  @override
  void initState() {
    final val = box.read(NMParameters.isNotificationAllowed);
    if (val == null) {
      setState(() {
        isNotificationAllowed = false;
      });
    } else {
      setState(() {
        isNotificationAllowed = val;
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.pushNotification,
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
                    const Icon(Icons.notification_add_outlined),
                    Text(
                      "Allow Push Notification",
                      style: GoogleFonts.poppins(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Switch(
                      value: isNotificationAllowed,
                      onChanged: (bool value) {
                        setState(
                          () {
                            isNotificationAllowed = !isNotificationAllowed;
                            box.write(NMParameters.isNotificationAllowed, isNotificationAllowed);
                          },
                        );
                      },
                    ),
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
