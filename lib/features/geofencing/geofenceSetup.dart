import 'package:native_geofence/native_geofence.dart';
import 'package:mobile_geofencing_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:flutter/foundation.dart';
import 'package:mobile_geofencing_app/features/Home/Homepagebackend.dart';

@pragma('vm:entry-point')
Future<void> geofenceTriggered(GeofenceCallbackParams params) async {
  // 1. Give the isolate priority
  await NativeGeofenceBackgroundManager.instance.promoteToForeground();

  try {
    // 2. MUST re-initialize Firebase in this specific bubble
    // Ensure you have: import 'package:firebase_core/firebase_core.dart';
    // and import 'firebase_options.dart';
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }

    // 3. Get the user
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('⚠️ No user found in background isolate. Are they logged in?');
      return;
    }
    final uid = user.uid;
    final db = DatabaseService();

    // 1. Fetch user data
    Map<String, dynamic>? userDatabasedata = await getUserDatabaseData();
    if (userDatabasedata == null) return;

    // 2. Safely get the active vehicle key (e.g., "Nash_car 69")
    final String? activeVehicleKey = userDatabasedata["activeVehicle"];
    final Map<Object?, Object?>? rawCars =
        userDatabasedata["userCars"] as Map<Object?, Object?>?;
    final Map<String, dynamic>? allusercars = rawCars != null
        ? Map<String, dynamic>.from(rawCars)
        : null;

    if (activeVehicleKey == null ||
        allusercars == null ||
        allusercars[activeVehicleKey] == null) {
      debugPrint('⚠️ Active vehicle or car list missing');
      return;
    }

    // 3. Extract the car map
    final String? activeKey = userDatabasedata["activeVehicle"]?.toString();
    if (activeKey == null || allusercars[activeKey] == null) return;

    final Map<String, dynamic> currentactivecar = Map<String, dynamic>.from(
      allusercars[activeKey],
    );

    final Map<String, dynamic> carDataToWrite = {
      "vehicleType": currentactivecar["vehicleType"],
      "vehicleColor": currentactivecar["vehicleColor"],
      "vehicleBrand": currentactivecar["vehicleBrand"],
      "vehicleModel": currentactivecar["vehicleModel"],
      "Platenumber": currentactivecar["Platenumber"], // Correct key
    };

    // 4. Perform your write
    switch (params.event) {
      case GeofenceEvent.enter:
        // State 1: Just arrived at the perimeter
        await db.writeData("GeofenceList/$uid", {
          "Name": user.displayName,
          "uniqueId": userDatabasedata["uniqueId"] ?? "No data",
          "enetredAt": getFormattedDate(),
          "status": "Arrived",
          "activecar": carDataToWrite,
          // activeVehicleKey: carDataToWrite,
        });
        debugPrint('🟢 User entered perimeter');
        break;

      case GeofenceEvent.dwell:
        // State 2: Has been inside for 5 minutes (The "Parked" state)
        await db.writeData("GeofenceList/$uid", {
          "Name": user.displayName,
          "uniqueId": userDatabasedata["uniqueId"] ?? "No data",
          "parkingAt": getFormattedDate(),
          "status": "Parked",
          "activecar": carDataToWrite,
          // activeVehicleKey: carDataToWrite,
        });
        debugPrint('🟡 User parked (Dwelled 5 mins)');
        break;

      case GeofenceEvent.exit:
        // State 3: Has left the perimeter
        await db.writeData("GeofenceList/$uid", {
          "Name": user.displayName,
          "uniqueId": userDatabasedata["uniqueId"] ?? "No data",
          "Leftat": getFormattedDate(),
          "status": "Left",
          "activecar": carDataToWrite,
          // activeVehicleKey: carDataToWrite,
        });
        debugPrint('🔴 User exited');
        break;
    }
  } catch (e) {
    debugPrint('❌ Isolate Logic Error: $e');
  } finally {
    // 5. Always release the priority
    await NativeGeofenceBackgroundManager.instance.demoteToBackground();
  }
}
//SCHOOL CORDS
//
//

//HOME CORDS
//15.110277
//120.653777

final zone1 = Geofence(
  id: 'school_gate_01',
  location: const Location(
    latitude: 15.018175051420986,
    longitude: 120.67093298065294,
  ),
  radiusMeters: 500,
  triggers: {GeofenceEvent.enter, GeofenceEvent.exit, GeofenceEvent.dwell},
  androidSettings: AndroidGeofenceSettings(
    // Trigger on both Enter AND Dwell
    initialTriggers: {GeofenceEvent.enter},
    // Set loitering to only 10 seconds for the test
    loiteringDelay: const Duration(seconds: 20),
    expiration: const Duration(days: 30),
    notificationResponsiveness: const Duration(seconds: 0),
  ),
  iosSettings: const IosGeofenceSettings(initialTrigger: true),
);

Future<void> setupGeofencing() async {
  await NativeGeofenceManager.instance.createGeofence(zone1, geofenceTriggered);

  debugPrint('✅ Geofence registered: ${zone1.id}');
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

// @pragma('vm:entry-point')
// Future<void> geofenceTriggered(GeofenceCallbackParams params) async {
//   // 1. Immediately tell Android this is a high-priority task
//   await NativeGeofenceBackgroundManager.instance.promoteToForeground();

//   // 2. Use a standard print (some emulators catch 'print' better than 'debugPrint')
//   print('!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!');
//   print('⚠️ ISOLATE STARTED: ${params.event} ⚠️');
//   print('!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!');

//   // 3. Demote after a small delay
//   await Future.delayed(const Duration(seconds: 5));
//   await NativeGeofenceBackgroundManager.instance.demoteToBackground();
// }
