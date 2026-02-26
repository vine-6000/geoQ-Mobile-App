import 'package:native_geofence/native_geofence.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mobile_geofencing_app/firebase_options.dart'; // your existing options file
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

@pragma('vm:entry-point')
Future<void> geofenceTriggered(GeofenceCallbackParams params) async {
  await NativeGeofenceBackgroundManager.instance.promoteToForeground();

  try {
    // Initialize Firebase if not already initialized
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint('✅ Firebase initialized in background isolate');
    }
    // Initialize Hive in the background isolate
    final appDocDir = await getApplicationDocumentsDirectory();
    Hive.init(appDocDir.path);

    // Open Hive boxes
    final userBox = await Hive.openBox('user_data');
    final eventsBox = await Hive.openBox('geofence_events');

    // Get cached user info
    final userInfo = userBox.get('currentUser');
    if (userInfo == null) {
      debugPrint('⚠️ No user info in Hive, skipping geofence event');
      return;
    }

    // Prepare event data
    final eventData = {
      'event': params.event.name, // enter / exit
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'userInfo': userInfo, // Name + uniqueId
    };

    // Store event in Hive as backup
    await eventsBox.add(eventData);

    // Minimal Firebase write
    final db = DatabaseService();
    final uid = userInfo['uniqueId'];
    final userName = userInfo['Name'];
    final activeCar = userInfo['activecar'];
    final formattedTime = getFormattedDate();

    if (params.event == GeofenceEvent.enter) {
      await db.writeData("GeofenceList/$uid", {
        "Name": userName,
        "uniqueId": uid,
        "enteredTime": formattedTime,
        "leftTime": null,
        "status": "Arrived",
        "activecar": activeCar,
      });
      debugPrint('🟢 Firebase: Arrived for $uid');
    } else if (params.event == GeofenceEvent.exit) {
      await db.updateData(
        path: "GeofenceList/$uid",
        data: {"status": "Left", "leftTime": formattedTime},
      );
      debugPrint('🔴 Firebase: Left for $uid');
    }
  } catch (e) {
    debugPrint('❌ Background Error: $e');
  } finally {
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
  radiusMeters: 150,

  // Only real physical boundary crossingsq
  triggers: {GeofenceEvent.enter, GeofenceEvent.exit},

  androidSettings: AndroidGeofenceSettings(
    initialTriggers: {GeofenceEvent.enter},
    expiration: const Duration(days: 30),

    // Keep responsive but not aggressive, //!SET THIS TO 5 AT MINIMUM
    notificationResponsiveness: const Duration(seconds: 0),
  ),
  iosSettings: const IosGeofenceSettings(initialTrigger: true),
);

Future<void> setupGeofencing({int retries = 3}) async {
  int attempt = 0;
  while (attempt < retries) {
    try {
      await NativeGeofenceManager.instance.createGeofence(
        zone1,
        geofenceTriggered,
      );
      debugPrint('✅ GEOFENCE REGISTERED: ${zone1.id}');
      return; // success
    } catch (e) {
      attempt++;
      debugPrint('❌ Failed to register geofence (attempt $attempt): $e');
      if (attempt < retries) {
        await Future.delayed(const Duration(seconds: 2)); // wait before retry
      } else {
        debugPrint('❌ GEOFENCE FAILED AFTER $retries ATTEMPTS');
      }
    }
  }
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

  // Add seconds here
  String second = date.second.toString().padLeft(2, '0');

  // Returning with seconds included before the AM/PM period
  return "$year-$month-$day $hourStr:$minute:$second $period";
}
