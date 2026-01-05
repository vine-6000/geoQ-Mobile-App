import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/HelloWelcomebanner.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';
import 'package:mobile_geofencing_app/features/geofencing/SoftLockpage.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:mobile_geofencing_app/features/geofencing/geofenceSetup.dart';

import 'Homepagebackend.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with WidgetsBindingObserver {
  //App permission logic
  bool isLocationAlwaysGranted = false;
  bool geofenceInitialized = false;
  @override
  void initState() {
    super.initState();

    //waits for the UI to finish building before running
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sendReqPermission();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    //!app is visible, in the foreground, and interactive.
    //!When app is oppened back up
    if (state == AppLifecycleState.resumed) {
      // once kabalik ng user from Settings, Re-check permission.
      _checkInitialPermission();
    }
  }

  Future<void> _checkInitialPermission() async {
    final status = await Permission.locationAlways.status;

    if (status.isGranted) {
      setState(() {
        isLocationAlwaysGranted = true;
      });
      // Only initialize geofence now
      if (!geofenceInitialized) {
        geofenceInitialized = true;
        await setupGeofencing();
      }
    }
  }

  Future<void> sendReqPermission() async {
    PermissionStatus status = await Permission.location.request();

    //if User didnot clicked Allow while using the app / Ask everytime
    if (!status.isGranted) {
      return;
    }

    PermissionStatus status_2 = await Permission.locationAlways.request();
    if (status_2.isGranted) {
      print("User clicked 'Allow location always'");
    }

    _checkInitialPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  //Geofence Logic

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Appcolors.white,

      body: isLocationAlwaysGranted
          ? Stack(
              children: [
                helloWelcomebanner(phonewidth, phoneheight),
                geoQ1(),
                HelloUser(),
                buttons(phoneheight, context),
              ],
            )
          : softLockScreen(),
    );
  }
}

Widget buttons(int phoneheight, BuildContext context) {
  return Padding(
    padding: EdgeInsets.only(top: phoneheight.toDouble() * 0.3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.addcarinfo);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.defButtonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // bigger = more rounded
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
          ),
          child: boldlato('Add a car', Appcolors.defTextfieldBGcolor, 14, 1.5),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.addstudentinfo);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.defButtonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // bigger = more rounded
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
          ),
          child: boldlato(
            'add a student',
            Appcolors.defTextfieldBGcolor,
            14,
            1.5,
          ),
        ),
      ],
    ),
  );
}

class HelloUser extends StatefulWidget {
  const HelloUser({super.key});

  @override
  State<HelloUser> createState() => _HelloUserState();
}

class _HelloUserState extends State<HelloUser> {
  String? displayname;
  String? email;
  String? role;
  String? uniqueId;

  bool isloading = true;

  Map<String, dynamic> userData = {};

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    Map<String, dynamic>? userAuthdata = await getUserAuthdata();
    Map<String, dynamic>? userDatabasedata = await getUserDatabaseData();

    if (!mounted) return;

    if ((userAuthdata != null) && (userDatabasedata != null)) {
      //assign the value of the 2 maps into a singular map

      userData = {...userAuthdata, ...userDatabasedata};

      displayname = userData["displayName"] ?? "N/A";
      email = userData["email"] ?? "N/A";
      role = userData['role'] ?? "N/A";
      uniqueId = userData['uniqueId'] ?? "N/A";

      // Safely check for cars, Always null check
      if (userData['userCars'] != null) {
        var cars = userData['userCars'] as Map<dynamic, dynamic>;

        if (cars['plateNum1'] != null) {
          final car_1 = cars['plateNum1'] as Map<dynamic, dynamic>;
          // print("Car 1 Brand: ${car_1['carbrand']}");
          // print("Car 1 Color: ${car_1['carcolor']}");
        } else {
          print("Car 1 data is missing in the database");
        }

        if (cars['plateNum2'] != null) {
          final car_1 = cars['plateNum2'] as Map<dynamic, dynamic>;

          // print("Car 2 Brand: ${car_1['carbrand']}");
          // print("Car 2 Color: ${car_1['carcolor']}");
        } else {
          print("Car 2 data is missing in the database");
        }
      }
      setState(() {
        isloading = false;
      });
    } else {
      showBeautifulSnackBar(
        context,
        message: "Something went wrong loading the data",
        type: SnackBarType.error,
      );
      setState(() {
        isloading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();

    return isloading
        ? Loadingwidget()
        : Align(
            alignment: Alignment.center,
            child: Container(
              width: phonewidth * 0.85,
              height: phoneheight * 0.2,
              color: Appcolors.defButtonColor,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Lato("Username: $displayname", Appcolors.white, 20, 0),
                  Lato("Email: $email", Appcolors.white, 20, 0),
                  Lato("Role: $role", Appcolors.white, 20, 0),
                  Lato("Unique ID: $uniqueId", Appcolors.white, 20, 0),
                ],
              ),
            ),
          );
  }
}
