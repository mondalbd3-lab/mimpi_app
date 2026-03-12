import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;

  /// Chat demo stable রাখার জন্য anonymous sign-in.
  /// চাইলে পরে login/register দিয়ে replace করতে পারবে।
  static Future<void> ensureSignedIn() async {
    if (_auth.currentUser != null) return;
    await _auth.signInAnonymously();

    // users/{uid} minimal profile
    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      await _db.collection('users').doc(uid).set({
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  }

  static String? get uid => _auth.currentUser?.uid;

  static Future<void> signOut() async {
    await _auth.signOut();
  }

  /// ✅ Play Store requirement: account deletion (user-initiated)
  /// Note: Firebase may require recent login → then we show error.
  static Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;
    final uid = user.uid;

    // delete user document (keep reports/messages; safer)
    await _db.collection('users').doc(uid).set({
      'deletedAt': FieldValue.serverTimestamp(),
      'online': false,
    }, SetOptions(merge: true));

    // try delete auth user
    await user.delete();
  }
}
