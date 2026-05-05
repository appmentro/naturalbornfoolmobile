import '../../common_functions/common_imports.dart';

class ManageMyAccount extends StatelessWidget {
  const ManageMyAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          NNavigationTitleStrings.manageAccount,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 18,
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
              children: [
                InkWell(
                  onTap: () {},
                  child: const ChipButton(
                    icon: Icons.vpn_key_rounded,
                    title: NButtonLabelStrings.changePassword,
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

class ChipButton extends StatelessWidget {
  final String title;
  final IconData icon;
  const ChipButton({
    Key? key,
    required this.icon,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.0,
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(
            width: 20.0,
          ),
          Text(
            NPlaceholderStrings.changePassword,
            style: GoogleFonts.poppins(
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
