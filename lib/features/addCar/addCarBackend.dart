import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<String?> addCarInfo(
  String vehicleType,
  String vehicleColor,
  String vehicleBrand,
  String vehicleModel,
  String vehiclePlatenumber,
) async {
  // Validate inputs first
  if (vehicleType.isEmpty ||
      vehicleColor.isEmpty ||
      vehicleBrand.isEmpty ||
      vehicleModel.isEmpty ||
      vehiclePlatenumber.isEmpty) {
    return "Please fill up all the text fields";
  }

  User? user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return "User does not exist";
  }

  final studentData = {
    'vehicleType': vehicleType,
    'vehicleColor': vehicleColor,
    'vehicleBrand': vehicleBrand,
    'vehicleModel': vehicleModel,
    'AddedAt': getFormattedDate(),
  };

  bool success = await DatabaseService().writeData(
    "Users/${user.uid}/userCars/$vehiclePlatenumber",
    studentData,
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
