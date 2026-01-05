import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
    Map<String, dynamic> userData = Map<String, dynamic>.from(
      snapshot.value as Map,
    );
    //return the map to be read
    return userData;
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
