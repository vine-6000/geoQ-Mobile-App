import 'package:firebase_auth/firebase_auth.dart';

class Authservice {
  String errMessage = '';

  Future<bool> signup({
    required String email,
    required String password,
    required String displayName,
  }) async {
    errMessage = ''; // reset before each attempt

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      // Set display name
      await userCredential.user!.updateDisplayName(displayName);
      await userCredential.user!.reload(); // refresh the user info
      return true; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          errMessage = 'This email is already registered.';
          break;

        case 'invalid-email':
          errMessage = 'Please enter a valid email address.';
          break;

        case 'weak-password':
          errMessage = 'Password must be at least 6 characters.';
          break;

        case 'operation-not-allowed':
          errMessage = 'Email/password sign-up is disabled.';
          break;

        case 'network-request-failed':
          errMessage = 'No internet connection.';
          break;

        default:
          errMessage = 'Registration failed. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    errMessage = '';
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          errMessage = 'No account found with this email.';
          break;
        case 'wrong-password':
          errMessage = 'Incorrect password.';
          break;
        case 'invalid-email':
          errMessage = 'Please enter a valid email address.';
          break;
        case 'too-many-requests':
          errMessage = 'Too many login attempts. Try again later.';
          break;
        case 'network-request-failed':
          errMessage = 'No internet connection.';
          break;
        default:
          errMessage = 'Login failed. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  Future updateUsername({
    required String email,
    required String password,
  }) async {
    final User? user = FirebaseAuth.instance.currentUser;

    user?.updateDisplayName("hello");
  }
}
