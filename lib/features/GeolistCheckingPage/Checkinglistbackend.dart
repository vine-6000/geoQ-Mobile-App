import 'package:flutter/widgets.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

Stream<Map<String, dynamic>?> getGeolist() async* {
  yield* DatabaseService().listenToPath("GeofenceList").map((event) {
    final value = event.snapshot.value;
    if (value == null) return null;

    // Since GeofenceList contains User IDs as keys,
    // value is a Map of Maps.
    return Map<String, dynamic>.from(value as Map);
  });
}

Future<String?> informkiosk(String uid) async {
  final appDocDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocDir.path);

  // Open Hive boxes
  final userBox = await Hive.openBox('user_data');

  // Get cached user info
  final userInfo = userBox.get('currentUser');
  if (userInfo == null) {
    debugPrint('⚠️ No user info in Hive');
    return "⚠️ No user info in Hive";
  }
  final uid = userInfo['uniqueId'];
  final userName = userInfo['Name'];
  final activeCar = userInfo['activecar'];
  final formattedTime = getFormattedDate();

  // Minimal Firebase write
  try {
    final snapshot = await DatabaseService().readData(
      "GeofenceList/$uid/status",
    );

    if (snapshot == null || snapshot.value == "Left") {
      await DatabaseService().updateData(
        path: "GeofenceList/${uid}",

        data: {
          "Name": userName,
          "uniqueId": uid,
          "enteredTime": formattedTime,
          "leftTime": null,
          "status": "Arrived",
          "activecar": activeCar,
          "BUTTON USED": true,
        },
      );
      return null;
    }
    return "You are already displayed in the kiosk";
  } catch (e) {
    return "An error has Occured while displaying info to kiosk";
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
