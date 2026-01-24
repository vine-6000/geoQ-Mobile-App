import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';

Future<Map<String, dynamic>?> returnUserInfo() async {
  User? user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return {"Current status": "No user"};
  }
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
    return null;
  }
}

Future<String?> addCarInfo(
  String vehicleType,
  String vehicleColor,
  String vehicleBrand,
  String vehicleModel,
  String vehiclePlatenumber,
) async {
  // Validate inputs first
  if (vehicleType.isEmpty ||
      vehicleBrand.isEmpty ||
      vehicleModel.isEmpty ||
      vehiclePlatenumber.isEmpty) {
    return "Please fill up all the text fields";
  }
  if (vehicleColor == "none") {
    return "Please pick a car color";
  }

  User? user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return "User does not exist";
  }

  final Cardata = {
    'vehicleType': vehicleType,
    'vehicleColor': vehicleColor,
    'vehicleBrand': vehicleBrand,
    'vehicleModel': vehicleModel,
    'Platenumber': vehiclePlatenumber,
    'AddedAt': getFormattedDate(),
  };

  bool success = await DatabaseService().writeData(
    "Users/${user.uid}/userCars/$vehiclePlatenumber",
    Cardata,
  );

  if (!success) {
    return DatabaseService().errMessage;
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

Future<Map<String, dynamic>?> getusercar(String platenum) async {
  final User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return null;
  }

  final snapshot = await DatabaseService().readData(
    "Users/${user.uid}/userCars/$platenum",
  );

  // Check if snapshot exists
  if (snapshot != null && snapshot.value != null) {
    // Convert to Map<String, dynamic>
    Map<String, dynamic> userData = Map<String, dynamic>.from(
      snapshot.value as Map,
    );
    //return the map to be read
    return userData;
  } else {
    return null;
  }
}

Future<String?> deleteusercar(String platenum) async {
  final User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return "There is no user";
  }

  try {
    await DatabaseService().deleteData("Users/${user.uid}/userCars/$platenum");
  } catch (e) {
    return "Something went wrong while trying to delete the car's data";
  }
  return null;

  // Check if snapshot exists
}
