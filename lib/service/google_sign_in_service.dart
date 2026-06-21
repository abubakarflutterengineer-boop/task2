// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class GoogleSignInService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   final GoogleSignIn _googleSignIn = GoogleSignIn(
//     scopes: <String>['email', 'profile'],
//   );
//   //main sign in method
//   Future<User?> signInWithGoogle() async {
//     try {
//       await _googleSignIn.signOut();
//       GoogleSignInAccount? googleUser = await _googleSignIn.signInSilently();
//       googleUser ??= await _googleSignIn.signIn();
//       if (googleUser == null) {
//         return null;
//       }
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       if (googleAuth.idToken == null || googleAuth.accessToken == null) {
//         throw Exception("Missing Google Auth Token");
//       }
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//       final userCredential = await _auth.signInWithCredential(credential);
//       final user = userCredential.user;
//       if (user == null) {
//         throw Exception("Firebase user is null");
//       }
//       final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;
//       if (isNewUser) {
//         print("New Google user: ${user.email}");
//       } else {
//         print(" Existing Google user: ${user.email}");
//       }
//       return user;
//     } catch (e) {
//       print(" Google Sign-In Error: $e");
//       return null;
//     }
//   }

//   //sign out here
//   Future<void> signOut() async {
//     try {
//       await _googleSignIn.disconnect();
//       await _googleSignIn.signOut();
//       await _auth.signOut();
//     } catch (e) {
//       print(" Sign out error: $e");
//     }
//   }
// }
