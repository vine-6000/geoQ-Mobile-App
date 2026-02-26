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
        case 'invalid-credential':
          errMessage = 'Invalid email or password. Please try again.';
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

  // Change password
  Future<bool> changePassword(String newPassword) async {
    errMessage = '';
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        errMessage = 'No user is currently logged in.';
        return false;
      }
      await user.updatePassword(newPassword);
      return true;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'weak-password':
          errMessage = 'Password must be at least 6 characters.';
          break;
        case 'requires-recent-login':
          errMessage = 'Please re-login to change your password.';
          break;
        default:
          errMessage = 'Failed to change password. Try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    errMessage = '';
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return true; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          errMessage = 'The email address is not valid.';
          break;
        case 'user-not-found':
          errMessage = 'No account found with this email.';
          break;
        case 'too-many-requests':
          errMessage = 'Too many requests. Please try again later.';
          break;
        case 'network-request-failed':
          errMessage = 'No internet connection. Please check your network.';
          break;
        default:
          errMessage = 'Failed to send password reset email. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  Future<bool> sendEmailVerification() async {
    errMessage = '';
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        errMessage = 'No signed-in user found.';
        return false;
      }
      if (user.emailVerified) {
        errMessage = 'Your email is already verified.';
        return false;
      }
      await user.sendEmailVerification();
      return true; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'requires-recent-login':
          errMessage = 'Please log in again to send a verification email.';
          break;
        case 'network-request-failed':
          errMessage = 'No internet connection. Please check your network.';
          break;
        case 'user-disabled':
          errMessage = 'Your account has been disabled.';
          break;
        default:
          errMessage = 'Failed to send verification email. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  Future<bool> updateUsername(String newDisplayName) async {
    errMessage = '';
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        errMessage = 'No signed-in user found.';
        return false;
      }
      await user.updateDisplayName(newDisplayName);
      await user.reload(); // refresh the user info
      return true; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'requires-recent-login':
          errMessage = 'Please log in again to update your display name.';
          break;
        case 'network-request-failed':
          errMessage = 'No internet connection. Please check your network.';
          break;
        default:
          errMessage = 'Failed to update display name. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  Future<bool> updateEmail(String newEmail) async {
    errMessage = '';
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        errMessage = 'No signed-in user found.';
        return false;
      }
      await user.verifyBeforeUpdateEmail(newEmail);
      await user.reload(); // refresh user info
      return true; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          errMessage = 'This email is already registered.';
          break;
        case 'invalid-email':
          errMessage = 'Please enter a valid email address.';
          break;
        case 'requires-recent-login':
          errMessage = 'Please log in again to update your email.';
          break;
        case 'network-request-failed':
          errMessage = 'No internet connection. Please check your network.';
          break;
        default:
          errMessage = 'Failed to update email. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  // Delete account
  Future<bool> deleteAccount() async {
    errMessage = '';
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        errMessage = 'No user is currently logged in.';
        return false;
      }
      await user.delete();
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        errMessage = 'Please re-login to delete your account.';
      } else {
        errMessage = 'Failed to delete account. Try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  // Re-authenticate (optional helper for email/password changes)
  Future<bool> reauthenticate(String email, String password) async {
    errMessage = '';
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        errMessage = 'No user is currently logged in.';
        return false;
      }
      final cred = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await user.reauthenticateWithCredential(cred);
      return true;
    } on FirebaseAuthException catch (e) {
      errMessage = e.message ?? 'Failed to re-authenticate.';
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  // Sign out
  Future<bool> signOut() async {
    errMessage = '';
    try {
      await FirebaseAuth.instance.signOut();
      return true;
    } catch (_) {
      errMessage = 'Failed to sign out. Try again later.';
      return false;
    }
  }
}
