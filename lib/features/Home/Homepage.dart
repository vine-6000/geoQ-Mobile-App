import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';

import 'package:mobile_geofencing_app/core/widgets/CustombottomnavBar.dart';
import 'package:mobile_geofencing_app/features/GeolistCheckingPage/CheckgeofenceList.dart';
import 'package:mobile_geofencing_app/features/Userprofile/Viewuserprofile.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'Homepagebackend.dart';
import 'package:url_launcher/url_launcher.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  Future<void> _launchURL() async {
    final Uri url = Uri.parse(
      'https://drive.google.com/drive/folders/1aNVIsjpmT2a1OzUSC8p7mAdxlW6IDTEP?fbclid=IwY2xjawPxfppleHRuA2FlbQIxMQBzcnRjBmFwcF9pZAEwAAEevGJrQCa-p0Lc_fyps1Rqa6kj1HVshaNVF8_5MZNeaH7-PoroKLhVprGTkb8_aem_7mc4vlRypxIIXAPoMqo8fQ',
    );

    try {
      // mode: LaunchMode.externalApplication is the best choice here
      // as it avoids Google Drive login issues inside an in-app webview.
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      if (mounted) {
        showBeautifulSnackBar(
          context,
          message: "Could not open the link. Please check your internet.",
          type: SnackBarType.error,
        );
      }
      debugPrint(e.toString());
    }
  }
  //App permission logic

  bool isLocationAlwaysGranted = false;
  bool geofenceInitialized = false;

  int currentpageindex = 1;
  Map<String, dynamic> userData = {};
  String? displayname;
  String? email;
  String? role;
  String? uniqueId;
  String? platenum;
  String currentactiveVehicle = "none";
  Map<dynamic, dynamic>? cars;

  bool newuser = true;

  late Stream<DataSnapshot?> _userStream;

  @override
  void initState() {
    super.initState();
    // Initialize it ONCE here
    _userStream = DatabaseService().streamData(
      "Users/${FirebaseAuth.instance.currentUser!.uid}",
    );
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
        type: SnackBarType.error,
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
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Appcolors.lighterdefBGcolor,
        extendBody: true,
        body: StreamBuilder<DataSnapshot?>(
          stream: _userStream,
          builder: (context, snapshot) {
            // LADDER STEP 1: Check if we are still connecting
            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return Loadingwidget();
            }

            // LADDER STEP 2: Check for errors
            if (snapshot.hasError) {
              return Geologicasemibold(
                "Error: ${snapshot.error}",
                Appcolors.defButtonColor,
                17,
                0,
              );
            }

            // LADDER STEP 3: Check if the data exists
            if (snapshot.hasData && snapshot.data != null) {
              // NOW you can safely use your data
              final value = snapshot.data!.value;
              if (value is! Map) {
                return Center(child: Text("Invalid user data"));
              }

              final myData = Map<String, dynamic>.from(value);

              displayname = myData["displayName"] ?? "N/A";
              email = myData["email"] ?? "N/A";
              role = myData['role'] ?? "N/A";
              uniqueId = myData['uniqueId'] ?? "N/A";

              currentactiveVehicle = myData['activeVehicle'] ?? 'none';
              cars = myData['userCars'] ?? null;
              print("User Cars: $cars");
              debugPrint("$displayname's cars");

              // ================= Hive Update =================
              final userBox = Hive.box('user_data');

              // Extract active car data
              final Map<String, dynamic> activeCarData =
                  cars?[currentactiveVehicle] != null
                  ? Map<String, dynamic>.from(cars![currentactiveVehicle])
                  : {};

              // Only update if data changed
              final currentHiveData = userBox.get('currentUser');
              if (currentHiveData == null ||
                  currentHiveData['Name'] != displayname ||
                  currentHiveData['uniqueId'] != uniqueId ||
                  currentHiveData['activecar'] != activeCarData) {
                userBox.put('currentUser', {
                  'Name': displayname,
                  'uniqueId': uniqueId,
                  'activecar': activeCarData,
                });
                debugPrint("✅ Hive updated with latest user info");
              }
              // ===============================================

              // ================= Return UI ===================
              if (currentpageindex == 2) {
                return Userprofile(
                  displayname: displayname,
                  email: email,
                  role: role,
                  uniqueId: uniqueId,
                );
              } else if (currentpageindex == 3) {
                return Checkgeofencelist(uid: uniqueId ?? "No",);
              } else {
                return Stack(
                  children: [
                    geoQ1(),
                    LearnMore(
                      phWidth: phonewidth,
                      phHeight: phoneheight,
                      onLaunch: _launchURL,
                    ),
                    welcomeuser(
                      username: displayname,
                      userId: uniqueId,
                      phoneheight: phoneheight,
                    ),
                    middleWidgets(
                      currentactiveVehicle: currentactiveVehicle,
                      platenumber: platenum,
                      displayname: displayname,
                      uid: uniqueId,
                      cars: cars,
                      onCarSelected: onCarSelected,
                    ),
                  ],
                );
              }
            }

            // LADDER STEP 4: Default/Empty state
            return Center(
              child: Geologicasemibold(
                "No Data Found.",
                Appcolors.defButtonColor,
                17,
                0,
              ),
            );
          },
        ),

        // use stream builder to check if nav bas should disapear or appear
        bottomNavigationBar: StreamBuilder<DataSnapshot?>(
          stream: _userStream,
          builder: (context, snapshot) {
            // Hide nav bar while loading or no data
            if (snapshot.connectionState == ConnectionState.waiting ||
                !snapshot.hasData ||
                snapshot.data?.value == null) {
              return const SizedBox.shrink();
            }

            // Show nav bar once data is ready
            return currentpageindex == 1
                ? Custombottomnavbar(
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                    onLeftPressed: () {},
                    onCenterPressed: () {
                      setState(() {
                        currentpageindex = 2;
                      });
                    },
                    onRightPressed: () {
                      setState(() {
                        currentpageindex = 3;
                      });
                    },
                    onCentertcolor: Appcolors.white,
                    onLeftcolor: Appcolors.Grey_2,
                    onRighttcolor: Appcolors.white,
                  )
                : currentpageindex == 2
                ? Custombottomnavbar(
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                    onLeftPressed: () {
                      setState(() {
                        currentpageindex = 1;
                      });
                    },
                    onCenterPressed: () {},
                    onRightPressed: () {
                      setState(() {
                        currentpageindex = 3;
                      });
                    },
                    onCentertcolor: Appcolors.Grey_2,
                    onLeftcolor: Appcolors.white,
                    onRighttcolor: Appcolors.white,
                  )
                : Custombottomnavbar(
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                    onLeftPressed: () {
                      setState(() {
                        currentpageindex = 1;
                      });
                    },
                    onCenterPressed: () {
                      setState(() {
                        currentpageindex = 2;
                      });
                    },
                    onRightPressed: () {},
                    onCentertcolor: Appcolors.white,
                    onLeftcolor: Appcolors.white,
                    onRighttcolor: Appcolors.Grey_2,
                  );
          },
        ),
      ),
    );
  }
}

class welcomeuser extends StatelessWidget {
  final String? username;
  final String? userId;
  final int phoneheight;
  const welcomeuser({
    required this.username,
    required this.userId,
    required this.phoneheight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
              child: Icon(
                Icons.house_outlined,
                size: 30,
                color: Appcolors.black,
              ),
            ),
            SizedBox(width: 20),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HammersmithOne("HOME", Appcolors.black, 35, 1),
                Geologica("Welcome $username", Appcolors.black, 15, 0),
                Geologica("UID: $userId", Appcolors.black, 15, 0),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LearnMore extends StatelessWidget {
  final int phWidth;
  final int phHeight;
  final VoidCallback onLaunch;
  const LearnMore({
    required this.phWidth,
    required this.phHeight,
    super.key,
    required this.onLaunch,
  });

  @override
  Widget build(BuildContext context) {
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HammersmithOne("Learn More!", Appcolors.black, 30, 2),
                    Padding(
                      padding: const EdgeInsets.only(left: 3),
                      child: Geologica(
                        "How geoQ works ?",
                        Appcolors.black,
                        15,
                        0,
                      ),
                    ),
                    SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        showBeautifulSnackBar(
                          context,
                          message: "Redirecting to Tutorial Drive",
                          type: SnackBarType.info,
                        );
                        onLaunch();
                        // Navigator.pushNamed(context, "AppRoutes.addcarinfo");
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
                      child: Geologicabold('Tutorial', Appcolors.black, 14, .5),
                    ),
                  ],
                ),

                Expanded(
                  child: SizedBox(
                    height:
                        200, // Give it a fixed height so the Row knows the limits!
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          bottom:
                              -phHeight *
                              0.04, // Adjust these to get your "cut off" look
                          right: -110,

                          child: Image.asset(
                            "assets/DesPngs/Cargovroom.png",
                            width:
                                phWidth *
                                0.8, // Slightly wider than its container
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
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
    //   int phonewidth = MediaQuery.of(context).size.width.toInt();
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
              Geologica("Which vehicle will you", Appcolors.black, 17, 0),
              Geologica("be using today?", Appcolors.black, 17, 0),
              Geologica("Select brand / model", Appcolors.black, 13, 0),
              SizedBox(height: 10),
              SizedBox(
                width: 170,
                height: 50,

                child: DRopdownmenu(
                  currentactiveVehicle: widget.currentactiveVehicle,
                  cars: widget.cars,
                  onCarSelected: widget.onCarSelected,
                ),
              ),
            ],
          ),

          Container(
            width: phonewidth * 0.45,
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
                          Geologicabold("All Vehicles", Appcolors.black, 17, 0),
                          SizedBox(height: 20),
                          Container(
                            width: 120,
                            height: 70,
                            color: Colors.transparent,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  // Adjust these to get your "cut off" look
                                  bottom: -40,
                                  right: -30,
                                  child: Image.asset(
                                    "assets/DesPngs/SoloCar.png",
                                    width:
                                        200, // Slightly wider than its container
                                    fit: BoxFit.contain,
                                  ),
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

class DRopdownmenu extends StatefulWidget {
  final Function(String) onCarSelected;
  final String currentactiveVehicle;
  final Map<dynamic, dynamic>? cars;

  const DRopdownmenu({
    required this.currentactiveVehicle,
    required this.cars,
    required this.onCarSelected,
    super.key,
  });

  @override
  State<DRopdownmenu> createState() => _DRopdownmenuState();
}

class _DRopdownmenuState extends State<DRopdownmenu> {
  String? userselectedcar;
  void initState() {
    super.initState();
    // Initialize the local state with the value from the database
    userselectedcar = widget.currentactiveVehicle;
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return widget.cars == null
        ? Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.4,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Column(
                children: [
                  Geologicabold(
                    "You dont have a",
                    Appcolors.black,
                    phonewidth * 0.04,
                    0,
                  ),
                  Geologicabold(
                    "registered car yet",
                    Appcolors.black,
                    phonewidth * 0.04,
                    0,
                  ),
                ],
              ),
            ),
          )
        : DropdownMenu(
            trailingIcon: Icon(
              Icons.arrow_drop_down,
              color: Appcolors.black,
              size: 26,
            ),
            selectedTrailingIcon: Icon(
              Icons.arrow_left,
              color: Appcolors.black,
              size: 26,
            ),
            textStyle: TextStyle(color: Appcolors.black),
            initialSelection: widget.currentactiveVehicle,
            label: (userselectedcar == null || userselectedcar == null)
                ? Text("Select your car")
                : boldlato("Active Car: ", Colors.green, 14, 0),
            menuHeight: 180,
            width: phonewidth * 0.42,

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
                  "${carData['vehicleBrand']}: ${carData['vehicleModel']}";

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
