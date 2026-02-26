import 'package:firebase_auth/firebase_auth.dart';

import 'auth_service.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';

Future<String?> usersignupMethod(
  String email,
  String password,
  String confirmPassword,

  String firstname,
  String lastname,
) async {
  String displayName = '$firstname $lastname';

  if (email.isEmpty ||
      password.isEmpty ||
      confirmPassword.isEmpty ||
      firstname.isEmpty ||
      lastname.isEmpty) {
    return "Please fill in all the fields";
  }
  if (password != confirmPassword) {
    return "Passwords do not match";
  } else {
    Authservice authservice = Authservice();
    final success = await authservice.signup(
      email: email,
      password: password,
      displayName: displayName,
    );

    if (!success) {
      return authservice.errMessage;
    }
  }

  final updatedatabseERROR = await updatedatabase(
    email,
    displayName,
    firstname,
    lastname,
  );
  if (updatedatabseERROR != null) {
    return updatedatabseERROR;
  }

  // if success, return null ,meaning no error message
  return null;
}

Future<String?> updatedatabase(
  String email,
  String displayName,
  String firstname,
  String lastname,
) async {
  final User? user = FirebaseAuth.instance.currentUser;
  if (user == null) return 'User not found after signup';

  DatabaseService databaseService = DatabaseService();

  // 1️⃣ Read Num_of_Users
  final snapshot = await databaseService.readData('Num_of_Users');
  int numOfUsers = 0;
  if (snapshot != null && snapshot.value != null) {
    numOfUsers = int.tryParse(snapshot.value.toString()) ?? 0;
  }

  numOfUsers++;

  String firstLetter = firstname[0].toUpperCase();
  String lastLetter = lastname[0].toUpperCase();
  String userUniqueId = "$firstLetter$lastLetter - 00$numOfUsers";

  final updateNumSuccess = await databaseService.writeAnyData(
    'Num_of_Users',
    numOfUsers,
  );
  if (!updateNumSuccess) {
    try {
      await user.delete();
    } catch (_) {}
    return 'Failed to update Num_of_Users: ${databaseService.errMessage}';
  }

  final userData = {
    'email': email,
    'displayName': displayName,
    'role': 'driver',
    'uniqueId': userUniqueId,
    'createdAt': getFormattedDate(),
    'activeVehicle': "none",
    'userCars': {},
    'userStudents': {},
  };

  final pathOfUserData = "Users/${user.uid}";
  final dbSuccess = await databaseService.writeData(pathOfUserData, userData);
  if (!dbSuccess) {
    try {
      await user.delete();
    } catch (_) {}
    return 'Failed to save user data: ${databaseService.errMessage}';
  }

  return null; // success
}

Future<String?> userloginMethod(String email, String password) async {
  if (email.isEmpty || password.isEmpty) {
    return "Please fill in all the fields";
  }

  Authservice authservice = Authservice();
  final success = await authservice.login(email: email, password: password);

  if (!success) {
    return authservice.errMessage;
  }

  User? user = FirebaseAuth.instance.currentUser;

  // 1. Check verification
  if (user == null || !user.emailVerified) {
    return "Account exists but is not verified! Redirecting to verification page";
  }

  // 2. Sync Database
  // We use the email from the 'user' object because that is the
  // official source of truth from Firebase Auth.
  final dbSuccess = await DatabaseService().updateData(
    path: "Users/${user.uid}",
    data: {"email": user.email},
  );

  if (!dbSuccess) {
    return "Login successful, but failed to sync profile data.";
  }

  return null; // Success!
}

Future<String?> resetPassword(String email) async {
  if (email.isEmpty) {
    return "Please enter an Email";
  }

  Authservice authservice = Authservice();
  final success = await authservice.resetPassword(email);

  if (!success) {
    return authservice.errMessage;
  }

  return null; // Success!
}

String getFormattedDate() {
  DateTime date = DateTime.now();
  String year = date.year.toString();
  String month = date.month.toString().padLeft(2, '0');
  String day = date.day.toString().padLeft(2, '0');

  // Convert to 12-hour format
  int hour = date.hour;
  String period = hour >= 12 ? 'PM' : 'AM';
  hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

  String hourStr = hour.toString().padLeft(2, '0');
  String minute = date.minute.toString().padLeft(2, '0');

  return "$year-$month-$day $hourStr:$minute $period";
}

Future<String?> Sendemailverification() async {
  Authservice authservice = Authservice();
  //this already cheks if the user is verified, if veriefied it will return "Your email is already verified."
  final success = await authservice.sendEmailVerification();
  if (!success) {
    return authservice.errMessage;
  }

  //if success, return null ,meaning no error message
  return null;
}
