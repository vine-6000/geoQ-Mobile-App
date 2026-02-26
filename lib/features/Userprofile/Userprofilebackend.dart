import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/features/authentication/auth_service.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';

Future<String?> deleteUserAccount(String password) async {
  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) return "No user logged in";

  Authservice authService = Authservice();
  DatabaseService dbService = DatabaseService();

  // 1. Re-authenticate first to minimize the chance of user.delete() failing
  bool isVerified = await authService.reauthenticate(user.email!, password);
  if (!isVerified) return "Incorrect password.";

  // 2. Fetch and store data in a temporary variable (The Backup)
  final snapshot = await dbService.readData("Users/${user.uid}");
  if (snapshot == null || snapshot.value == null) {
    return "Could not find user data to backup.";
  }

  // Storing the data locally
  final Map<dynamic, dynamic> backupData =
      snapshot.value as Map<dynamic, dynamic>;

  try {
    // 3. Delete from Database
    bool dbDeleted = await dbService.deleteData("Users/${user.uid}");
    if (!dbDeleted) return "Failed to remove database records.";

    // 4. Try to delete the Auth account
    await user.delete();

    // SUCCESS: The local 'backupData' variable will naturally go out of
    // scope and be cleared by memory management when the function finishes.
    FirebaseAuth.instance.signOut();
    return null;
  } catch (e) {
    // 5. REVERT: Auth deletion failed, so we restore the data
    // We use writeData (or writeAnyData) to put the backup back
    await dbService.writeData(
      "Users/${user.uid}",
      Map<String, dynamic>.from(backupData),
    );

    return "Authentication failed. Your data has been restored for safety. Error: $e";
  }
}

Future<String?> signoutuser() async {
  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return "There is no user logged in";
  }

  try {
    await FirebaseAuth.instance.signOut();
  } catch (e) {
    return "Something went wrong when trying to signout user";
  }
  return null;
}

Future<Map<String, dynamic>?> getUserDatabaseData() async {
  final User? user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return null; // Return null if no user
  }

  // Read user data from database
  final snapshot = await DatabaseService().readData("Users/${user.uid}");

  // Check if snapshot exists
  if (snapshot != null && snapshot.value != null) {
    // Convert to Map<String, dynamic>
    final rawData = snapshot.value as Map<Object?, Object?>;
    return Map<String, dynamic>.from(rawData);
  } else {
    return null; // Return null if no data
  }
}

// converts the Userauth data to a Map
Future<Map<String, dynamic>?> getUserAuthdata() async {
  final User? user = FirebaseAuth.instance.currentUser;

  if (user != null) {
    Map<String, String> userAuthdata = {
      "Displayname": user.displayName.toString(),
      'email': user.email.toString(),
    };

    return userAuthdata;
  }
  return null;
}

Future<String?> UpdateuserProfilename(String Firstname, String Lastname) async {
  // 1. Local Validation
  if (Firstname.trim().isEmpty || Lastname.trim().isEmpty) {
    return "Name cannot be empty";
  }
  if (Firstname.length > 20 || Lastname.length > 20) {
    return "Name is too long";
  }

  final User? user = FirebaseAuth.instance.currentUser;
  if (user == null) return "No user logged in";

  try {
    // 2. Read the current UniqueID from DB
    final snapshot = await DatabaseService().readData(
      "Users/${user.uid}/uniqueId",
    );

    String oldUid = snapshot?.value?.toString() ?? "";

    // 3. Extract Number (LL - NNN)
    List<String> parts = oldUid.split(" - ");
    String numericPart = (parts.length > 1) ? parts[1] : "000";

    // 4. Generate New ID
    String firstLetter = Firstname.trim()[0].toUpperCase();
    String lastLetter = Lastname.trim()[0].toUpperCase();
    String newUserUniqueId = "$firstLetter$lastLetter - $numericPart";
    String displayName = '${Firstname.trim()} ${Lastname.trim()}';

    // 5. Update Auth and Database
    await user.updateDisplayName(displayName);
    await DatabaseService().updateData(
      path: "Users/${user.uid}",
      data: {'uniqueId': newUserUniqueId, 'displayName': displayName},
    );

    return null; // Success!
  } catch (e) {
    debugPrint("Update Error: $e");
    return "Failed to update profile. Please check your connection.";
  }
}

Future<String?> changeUserEmail(String currentPassword, String newEmail) async {
  if (currentPassword.isEmpty || newEmail.isEmpty) {
    return "Email or password cannot be empty";
  }

  final User? user = FirebaseAuth.instance.currentUser;
  Authservice authService = Authservice();

  if (user == null) return "No user logged in";

  if (user.email == newEmail) {
    return "New Email cannot be the same as Current Email";
  }

  // Step 1: Re-authenticate (Security must come first!)
  bool isReauthenticated = await authService.reauthenticate(
    user.email!,
    currentPassword,
  );

  if (!isReauthenticated) {
    // If your AuthService sets errMessage to "invalid-credential" or similar,

    // you can return a specific message here:

    if (authService.errMessage.contains('credential') ||
        authService.errMessage.contains('password')) {
      return "The current password you entered is incorrect.";
    }
  }
  try {
    // Step 2: Use verifyBeforeUpdateEmail
    // This sends the link to the NEW email but DOES NOT change the account yet.
    await user.verifyBeforeUpdateEmail(newEmail);
    print("Firebase says the email was sent to $newEmail");
    // Note: We don't update the Database yet!
    // We only update the DB once they've actually verified and logged back in.
    // await DatabaseService().updateData(
    //   path: "Users/${user.uid}",
    //   data: {'email': newEmail},
    // );
    return null; // Return null to trigger a "Check your new email" message in UI
  } on FirebaseAuthException catch (e) {
    return e.message;
  }
}

Future<String?> changeUserPassword(
  String currentPassword,
  String newpassword,
) async {
  if (currentPassword.isEmpty || newpassword.isEmpty) {
    return "Password cannot be empty";
  }
  if (currentPassword == newpassword) {
    return "New password must be different from current password";
  }
  final User? user = FirebaseAuth.instance.currentUser;

  Authservice authService = Authservice();

  // Step 1: Re-authenticate the user
  bool isReauthenticated = await authService.reauthenticate(
    user!.email!,
    currentPassword,
  );

  if (!isReauthenticated) {
    // If your AuthService sets errMessage to "invalid-credential" or similar,
    // you can return a specific message here:
    if (authService.errMessage.contains('credential') ||
        authService.errMessage.contains('password')) {
      return "The current password you entered is incorrect.";
    }
    return authService.errMessage; // Returns whatever specific error happened
  }

  // Step 2: Change the user's password
  bool isPasswordChanged = await authService.changePassword(newpassword);
  if (!isPasswordChanged) {
    return "Failed to update password: ${authService.errMessage}";
  }

  return null; // Success
}

Future<String?> changeUserRole(String newRole) async {
  if (newRole.isEmpty) {
    return "Role cannot be empty";
  }

  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return "No user logged in";
  }
  String currentRole;

  // 1. Get the snapshot (which is a DataSnapshot?)
  final snapshot = await DatabaseService().readData("Users/${user.uid}/role");

  // 2. Check if it exists and extract the value
  if (snapshot != null && snapshot.value != null) {
    currentRole = snapshot.value.toString();
  } else {
    return "Role not found in database";
  }

  if (currentRole == newRole) {
    return "New role cant be the same as the current role";
  }

  if (newRole == "Admin" || newRole == "admin") {
    return "Sorry but only Irvine Dizon can be the Admin";
  }
  await DatabaseService().updateData(
    path: "Users/${user.uid}",
    data: {'role': newRole},
  );

  return null; // Success
}

Future<String?> removefromGeoQList(String uid) async {
  try {
    await DatabaseService().deleteData("GeofenceList/$uid");
  } catch (e) {
    return "Something went wrong when deleting User Geofence data";
  }

  return null; // Success
}
