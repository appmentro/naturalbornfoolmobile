import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  static Future<GoogleSignInAccount?> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn();
    final googleUser = await googleSignIn.signIn();
    if (googleUser != null) {
      return googleUser;
    } else {}
    return null;
  }

  static Future<void> signOut() async {
    final googleSignIn = GoogleSignIn();
    await googleSignIn.signOut();
  }
}

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class GoogleAuthService {
//   static Future<UserCredential?> signInWithGoogle() async {
//     try {
//       final GoogleSignIn googleSignIn = GoogleSignIn();
//       final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
//       if (googleUser == null) {
//         print("Google sign-in was canceled.");
//         return null;
//       }
//       final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
//       final OAuthCredential credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//       return await FirebaseAuth.instance.signInWithCredential(credential);
//     } catch (e) {
//       print("Google sign-in error: $e");
//       return null;
//     }
//   }

//   static Future<void> signOut() async {
//     await GoogleSignIn().signOut();
//     await FirebaseAuth.instance.signOut();
//   }
// }
