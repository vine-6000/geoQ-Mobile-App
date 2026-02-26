import 'package:flutter/widgets.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<Map<String, dynamic>?> getUserDatabaseData() async {
  try {
    final User? user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;
    await user.reload(); // Refresh the user's local state
    await user.getIdToken(true); // Force refresh the security token
    // TARGET THE CORRECT PATH
    final snapshot = await DatabaseService().readData("Users/${user.uid}");

    if (snapshot != null && snapshot.value != null) {
      final rawData = snapshot.value as Map<Object?, Object?>;
      return Map<String, dynamic>.from(rawData);
    }
    return null;
  } catch (e) {
    // If rules block the request, this prints the error instead of hanging
    debugPrint("Firebase Error: $e");
    return null;
  }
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
