import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';

Future<String?> checkAppVersion() async {
  final snapshot = await DatabaseService().readData("appConfig/min_version");

  if (snapshot != null && snapshot.value != null) {
    // Convert to Map<String, dynamic>

    //return the map to be read
    return snapshot.value.toString();
  } else {
    return null; // Return null if no data
  }
}
