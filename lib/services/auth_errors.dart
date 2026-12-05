import 'package:firebase_auth/firebase_auth.dart';

/// Turns a Firebase error code into a short Kinyarwanda message for the user.
/// Firebase's own messages are English and technical, so we map the few
/// codes a person can actually cause.
String authErrorMessage(FirebaseAuthException e) {
  switch (e.code) {
    case 'invalid-email':
      return 'Imeyili ntiyanditse neza.';
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
      return 'Imeyili cyangwa ijambobanga si byo.';
    case 'email-already-in-use':
      return 'Iyi meyili isanzwe ikoreshwa.';
    case 'weak-password':
      return 'Ijambobanga rigomba kugira nibura inyuguti 6.';
    case 'network-request-failed':
      return 'Nta interineti. Ongera ugerageze.';
    default:
      return 'Habaye ikibazo. Ongera ugerageze.';
  }
}
