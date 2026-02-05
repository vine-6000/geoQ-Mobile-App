import 'package:flutter/widgets.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';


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

//save the user's currenlt active car that they will be using
Future<String?> updateuserActivecar(String userActivecar) async {
  final User? user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return "There is no user";
  }
  bool success = await DatabaseService().updateData(
    path: 'Users/${user.uid}', // The path to the specific user's folder
    data: {
      'activeVehicle': userActivecar,
    }, // The specific key you want to update
  );

  if (success) {
    debugPrint("User Active car updated successfully!");
    return null;
  } else {
    debugPrint("Error: ${DatabaseService().errMessage}");
    return "Error: ${DatabaseService().errMessage}";
  }
}
