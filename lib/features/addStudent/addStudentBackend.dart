import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<String?> addStudentInfo(
  String stuFirstName,
  String stuLastName,
  String stuGradeLevel,
  String stuLRN,
  String relationshipToStudent,
) async {
  // Validate inputs first
  if (stuFirstName.isEmpty ||
      stuLastName.isEmpty ||
      relationshipToStudent.isEmpty ||
      stuGradeLevel.isEmpty ||
      stuLRN.isEmpty) {
    return "Please fill up all the text fields";
  }

  int stuGradeLevel_int = int.parse(stuGradeLevel);

  if (stuGradeLevel_int < 1 || stuGradeLevel_int > 12) {
    return "Grade level must be between 1 and 12";
  }

  User? user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return "User does not exist";
  }

  final studentData = {
    'StudentFirstName': stuFirstName,
    'StudentLastName': stuLastName,
    'GradeLevel': stuGradeLevel,
    'RelationshipToDriver': relationshipToStudent,
    'AddedAt': getFormattedDate(),
  };

  bool success = await DatabaseService().writeData(
    "Users/${user.uid}/userStudents/$stuLRN",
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
