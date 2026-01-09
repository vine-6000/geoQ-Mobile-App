import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';
import 'package:mobile_geofencing_app/features/geofencing/SoftLockpage.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:mobile_geofencing_app/features/geofencing/geofenceSetup.dart';
import 'package:mobile_geofencing_app/core/widgets/CustombottomnavBar.dart';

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

  bool isloading = true;

  Map<String, dynamic> userData = {};
  String? displayname;
  String? email;
  String? role;
  String? uniqueId;
  String? platenum;
  String currentactiveVehicle = "none";
  Map<dynamic, dynamic>? cars;
  @override
  void initState() {
    super.initState();

    //waits for the UI to finish building before running
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sendReqPermission();
      _loadUserData();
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

  //Load user data
  Future<void> _loadUserData() async {
    setState(() {
      isloading = true;
    });
    Map<String, dynamic>? userAuthdata = await getUserAuthdata();
    Map<String, dynamic>? userDatabasedata = await getUserDatabaseData();

    if (!mounted) return;
    setState(() {
      if ((userAuthdata != null) && (userDatabasedata != null)) {
        //assign the value of the 2 maps into a singular map

        userData = {...userAuthdata, ...userDatabasedata};

        displayname = userData["displayName"] ?? "N/A";
        email = userData["email"] ?? "N/A";
        role = userData['role'] ?? "N/A";
        uniqueId = userData['uniqueId'] ?? "N/A";

        currentactiveVehicle = userData['activeVehicle'] ?? 'none';
        debugPrint("$displayname's cars");

        // Safely check for cars, Always null check

        if (userData['userCars'] == null) {
          isloading = false;
          debugPrint("THERE IS NO USER CARS");
          return;
        }

        debugPrint("THERE ARE USER CARS PRESENT");

        cars = userData['userCars'] as Map<dynamic, dynamic>;
        debugPrint("$cars");
        isloading = false;
      } else {
        setState(() => isloading = false);
        showBeautifulSnackBar(
          context,
          message: "Something went wrong loading user the data",
          type: SnackBarType.error,
        );
      }
    });
  }

  Future<void> onCarSelected(String userActivecar) async {
    setState(() {
      currentactiveVehicle = userActivecar;
    });
    String? errmessage = await updateuserActivecar(userActivecar);
    if (errmessage != null) {
      showBeautifulSnackBar(
        context,
        message: "Something went wrong; $errmessage",
        type: SnackBarType.success,
      );
      debugPrint(errmessage);
    } else {
      showBeautifulSnackBar(
        context,
        message: "Your active car has now been updated!",
        type: SnackBarType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Appcolors.lighterdefBGcolor,
      extendBody: true,
      body: !isLocationAlwaysGranted
          ? softLockScreen()
          : isloading
          ? Loadingwidget()
          : Stack(
              children: [
                geoQ1(),

                learnMore(phonewidth, phoneheight, context),
                welcomeuser(displayname, uniqueId, phoneheight),

                middleWidgets(
                  currentactiveVehicle: currentactiveVehicle,
                  platenumber: platenum,
                  displayname: displayname,
                  uid: uniqueId,
                  cars: cars,
                  onCarSelected: onCarSelected,
                ),
              ],
            ),
      bottomNavigationBar: Custombottomnavbar(
        phonewidth: phonewidth,
        phoneheight: phoneheight,
        onLeftPressed: () {
          null;
        },
        onCenterPressed: () {
          //Navigator
        },
        onRightPressed: () {},
        onCentertcolor: Appcolors.white,
        onLeftcolor: Appcolors.Grey_2,
        onRighttcolor: Appcolors.white,
      ),
    );
  }
}

Widget welcomeuser(String? Username, String? UserId, int phoneheight) {
  return Padding(
    padding: EdgeInsets.only(top: phoneheight * 0.07, left: 15),
    child: Align(
      alignment: Alignment.topLeft,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: Appcolors.defBGcolor,
            radius: 24,
            child: Icon(Icons.house_outlined, size: 30),
          ),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HammersmithOne("HOME", Appcolors.black, 35, 1),
              Geologica("Welcome $Username", Appcolors.black, 15, 0),
              Geologica("UID: $UserId", Appcolors.black, 15, 0),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget learnMore(int phWidth, int phHeight, BuildContext context) {
  return Align(
    alignment: Alignment.topRight,
    child: Padding(
      padding: EdgeInsets.only(top: phHeight * 0.20),
      child: Container(
        width: phWidth * 0.9,
        height: 150,
        decoration: BoxDecoration(
          color: Appcolors.defBGcolor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HammersmithOne("Learn More!", Appcolors.black, 30, 2),
              Padding(
                padding: const EdgeInsets.only(left: 3),
                child: Geologica("How geoQ works ?", Appcolors.black, 15, 0),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "AppRoutes.addcarinfo");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Appcolors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      30,
                    ), // bigger = more rounded
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 3,
                  ),
                ),
                child: Geologicabold('Learn more', Appcolors.black, 14, .5),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class middleWidgets extends StatefulWidget {
  final String? uid;
  final Function(String) onCarSelected;
  final String? displayname;
  final String? platenumber;

  final String currentactiveVehicle;
  final Map<dynamic, dynamic>? cars;
  const middleWidgets({
    required this.displayname,
    required this.platenumber,
    required this.uid,
    required this.cars,
    required this.onCarSelected,
    required this.currentactiveVehicle,
    super.key,
  });

  @override
  State<middleWidgets> createState() => _middleWidgetsState();
}

class _middleWidgetsState extends State<middleWidgets> {
  bool pointleft = true;

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();

    return Padding(
      padding: EdgeInsets.fromLTRB(20, (phoneheight * 0.40), 0, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Geologica("Which vehicle will you", Appcolors.black, 19, 0),
              Geologica("be using today?", Appcolors.black, 19, 0),
              Geologica("Select brand / model", Appcolors.black, 14, 0),
              SizedBox(height: 10),
              Container(
                width: 190,
                height: 50,
                decoration: BoxDecoration(
                  color: Appcolors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: SizedBox(
                  width: 180,
                  height: 10,
                  child: Dopdownmenu(
                    currentactiveVehicle: widget.currentactiveVehicle,
                    cars: widget.cars,
                    onCarSelected: widget.onCarSelected,
                  ),
                ),
              ),
            ],
          ),

          Container(
            width: 170,
            height: 300,
            decoration: BoxDecoration(
              color: Appcolors.defButtonColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                bottomLeft: Radius.circular(40),
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SizedBox.expand(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Appcolors.white,
                      borderRadius: BorderRadius.all(Radius.circular(40)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Geologica("All Vehicles", Appcolors.black, 17, 0),
                          SizedBox(height: 20),
                          //! edit this to show the active car of user
                          Container(
                            width: 120,
                            height: 70,
                            color: Colors.grey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Lato(
                                  "Platenum of CAV",
                                  Appcolors.black,
                                  16,
                                  0,
                                ),
                                Lato(
                                  "${widget.currentactiveVehicle}",
                                  Appcolors.black,
                                  16,
                                  0,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.viewcars);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolors.defButtonColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  30,
                                ), // bigger = more rounded
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 3,
                              ),
                            ),
                            child: Geologicabold(
                              'VIEW',
                              Appcolors.white,
                              14,
                              .5,
                            ),
                          ),
                          SizedBox(height: 20),
                          Container(
                            width: 150,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Appcolors.defButtonColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                            ),
                            child: Center(
                              child: Geologica(
                                "UID: ${widget.uid}",
                                Appcolors.white,
                                15,
                                0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Dopdownmenu extends StatefulWidget {
  final Function(String) onCarSelected;
  final String currentactiveVehicle;
  final Map<dynamic, dynamic>? cars;
  const Dopdownmenu({
    required this.currentactiveVehicle,
    required this.cars,
    required this.onCarSelected,
    super.key,
  });

  @override
  State<Dopdownmenu> createState() => _DopdownmenuState();
}

class _DopdownmenuState extends State<Dopdownmenu> {
  String? userselectedcar;
  void initState() {
    super.initState();
    // Initialize the local state with the value from the database
    userselectedcar = widget.currentactiveVehicle;
  }

  @override
  Widget build(BuildContext context) {
    return widget.cars == null
        ? Center(
            child: Column(
              children: [
                Geologicaplain("You dont have a", Appcolors.black, 16, 0),
                Geologicaplain("registered car", Appcolors.black, 16, 0),
              ],
            ),
          )
        : DropdownMenu(
            initialSelection: widget.currentactiveVehicle,
            label: (userselectedcar == null || userselectedcar == "none")
                ? Text("Select your car")
                : boldlato("Active Car: ", Colors.green, 18, 0),
            menuHeight: 200,
            width: 190,

            menuStyle: MenuStyle(
              backgroundColor: WidgetStateProperty.all(Colors.white),
              elevation: WidgetStateProperty.all(10),

              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            // This property styles the "top box"
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Appcolors.white, // Background color of the box
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              labelStyle: TextStyle(color: Appcolors.Grey_3),
            ),

            dropdownMenuEntries: widget.cars!.entries.map((entry) {
              final carData = entry.value as Map<dynamic, dynamic>;

              // Create the string e.g. "Toyota: Corolla"

              String displayLabel =
                  "${carData['vehicleType']}: ${carData['vehicleModel']}";

              return DropdownMenuEntry<String>(
                value: entry.key.toString(), // The ID of the car
                label: displayLabel,
                labelWidget: Geologicaplain(
                  displayLabel,
                  Appcolors.black,
                  15,
                  0,
                ),
              );
            }).toList(),

            onSelected: (selected) {
              if (selected != null) {
                setState(() {
                  userselectedcar = selected;
                });
                // 3. Notify the parent widget
                widget.onCarSelected(selected);
              }
            },
          );
  }
}
