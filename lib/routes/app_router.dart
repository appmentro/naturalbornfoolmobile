import 'package:get/get.dart';
import 'package:naturalbornfoolmobile/view/auth/login_page.dart';
import 'package:naturalbornfoolmobile/view/auth/main_page.dart';
import 'package:naturalbornfoolmobile/view/auth/otp_page.dart';
import 'package:naturalbornfoolmobile/view/auth/sign_up_page.dart';
import 'package:naturalbornfoolmobile/view/home/edit_profile_page.dart';
import 'package:naturalbornfoolmobile/view/home/fans_page.dart';
import 'package:naturalbornfoolmobile/view/home/following_page.dart';
import 'package:naturalbornfoolmobile/view/home/hashtag_page.dart';
import 'package:naturalbornfoolmobile/view/home/home_page.dart';
import 'package:naturalbornfoolmobile/view/home/settings_page.dart';
import 'package:naturalbornfoolmobile/view/home/single_video_page.dart';
import 'package:naturalbornfoolmobile/view/settings/copyright_policy.dart';
import 'package:naturalbornfoolmobile/view/settings/manage_my_account.dart';
import 'package:naturalbornfoolmobile/view/settings/notification.dart';
import 'package:naturalbornfoolmobile/view/settings/privacy_and_policy.dart';
import 'package:naturalbornfoolmobile/view/settings/privacy_and_safety.dart';
import 'package:naturalbornfoolmobile/view/settings/push_notification.dart';
import 'package:naturalbornfoolmobile/view/settings/terms_and_conditions.dart';

class Routes {
  static const String privacypolicyRoute = '/privacy-policy';
  static const String mobile = '/mobile';
  static const String loginEmailRoute = '/login-email';
  static const String singupRoute = '/signup_page';
  static const String verifyEmailRoute = '/verify_email';
  static const String forgotPasswordRoute = '/forgotpassword_page';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String settings = '/settings';
  static const String editProfile = '/edit-profile';
  static const String termsCond = '/terms-cond';
  static const String privacyPolicy = '/privacy-policy';
  static const String copyrightPolicy = '/copyright-policy';
  static const String notification = '/notification';
  static const String pushNotification = '/push-notification';
  static const String manageAccount = '/ manage-account';
  static const String privacySafety = '/privacy-safety';
  static const String hashtag = '/hashtag';
  static const String singlevideo = '/singlevideo';
  static const String fans = '/fans';
  static const String following = '/following';
}

class NRouter {
  final List<GetPage> appRoutes = [
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.otp,
      page: () => const OtpPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.mobile,
      page: () => const MobileLoginPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomePage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.loginEmailRoute,
      page: () => EmailLoginPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.settings,
      page: () => const SettingsPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.editProfile,
      page: () => const EditProfilePage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.termsCond,
      page: () => const TermsAndConditionsPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.privacyPolicy,
      page: () => const PrivacyAndPolicyPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.copyrightPolicy,
      page: () => const CopyrightPolicy(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.notification,
      page: () => const NotificationScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.pushNotification,
      page: () => const PushNotificationPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.manageAccount,
      page: () => const ManageMyAccount(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.privacySafety,
      page: () => const PrivacyAndSafety(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.hashtag,
      page: () => const HashtagPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.singlevideo,
      page: () => const SingleVideoPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.fans,
      page: () => const FansPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.following,
      page: () => const FollowingPage(),
      transition: Transition.rightToLeft,
    ),
  ];
}
