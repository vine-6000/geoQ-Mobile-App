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

  String first_letter = firstname[0].toUpperCase();
  String last_letter = lastname[0].toUpperCase();
  String userUniqueId = "$first_letter$last_letter$numOfUsers";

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
    'unique-Id': userUniqueId,
    'user-cars': {
      "car1": {
        "carbrand": "Toyota",
        "platenumber": "ABC123",
        "carcolor": "Red",
      },
      "car2": {"carbrand": "Vios", "platenumber": "DEF567", "carcolor": "Blue"},
      "car3": {
        "carbrand": "Montero",
        "platenumber": "IDK909",
        "carcolor": "White",
      },
    },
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
  } else {
    Authservice authservice = Authservice();
    final success = await authservice.login(email: email, password: password);
    if (!success) {
      return authservice.errMessage;
    }
    User? user = FirebaseAuth.instance.currentUser;
    if (!user!.emailVerified) {
      return "Account exists but is not verified! Redirecting to verification page";
    }
  }
  //if success, return null ,meaning no error message
  return null;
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
