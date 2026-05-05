import 'package:naturalbornfoolmobile/controller/auth/login_controller.dart';
import '../../common_functions/common_imports.dart';

// ignore: must_be_immutable
class EmailLoginPage extends StatefulWidget {
  EmailLoginPage({Key? key}) : super(key: key);

  @override
  State<EmailLoginPage> createState() => _EmailLoginPageState();
}

class _EmailLoginPageState extends State<EmailLoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //Controller
    final loginController = Get.put(LoginController());
    return Scaffold(
      appBar: AppBar(
        title: const Text(NNavigationTitleStrings.login),
        titleTextStyle: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: MyFonts.size20,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 50.0),
          SizedBox(width: 100, height: 150, child: Image.asset(NImageName.nbfIcon)),
          const SizedBox(height: 50.0),
          Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 20.0, left: 20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300]!.withOpacity(0.8),
                      borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                    ),
                    child: TextFormField(
                      validator: (val) => val!.isEmpty ? NPlaceholderStrings.email : null,
                      cursorColor: Colors.purple,
                      controller: emailController,
                      style: const TextStyle(
                        color: Colors.purple,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.only(left: 20.0),
                        hintText: NLabelStrings.email,
                        hintStyle: TextStyle(
                          color: Colors.purple,
                          fontSize: 16.0,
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
                      color: Colors.grey[300]!.withOpacity(0.8),
                      borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                    ),
                    child: TextFormField(
                      validator: (val) => val!.length < 6 ? NPlaceholderStrings.password : null,
                      cursorColor: Colors.purple,
                      controller: passwordController,
                      style: const TextStyle(
                        color: Colors.purple,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                      obscureText: true,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.only(left: 20.0),
                        hintText: NLabelStrings.password,
                        hintStyle: TextStyle(
                          color: Colors.purple,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30.0),
                    onTap: () async {
                      var email = emailController.text;
                      var password = passwordController.text;
                      if (_formKey.currentState!.validate()) {
                        if (!loginController.isLoading.value) {
                          loginController.doLogin(email, password);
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
                      child:
                          (!loginController.isLoading.value)
                              ? const Text(
                                NButtonLabelStrings.login,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                              : const Center(child: CircularProgressIndicator(color: Colors.white)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
