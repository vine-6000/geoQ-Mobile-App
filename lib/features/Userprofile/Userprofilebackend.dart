import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';

Future<String?> deleteuseracccount() async {
  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return "There is no user logged in";
  }

  //Delete user first
  try {
    await user.delete();
    await DatabaseService().deleteData("Users/");
  } catch (e) {
    return "Something went wrong when trying to delete user data";
  }

  //Signout user after
  String? errmessage = await signoutuser();
  if (errmessage != null) {
    return errmessage;
  }
  return null;
}

Future<String?> signoutuser() async {
  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return "There is no user logged in";
  }

  try {
    await FirebaseAuth.instance.signOut();
  } catch (e) {
    return "Something went wrong when trying to signout user";
  }
  return null;
}
