import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';

import 'package:mobile_geofencing_app/core/widgets/CustombottomnavBar.dart';

import 'Homepagebackend.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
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

    _loadUserData();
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
      body: isloading
          ? Loadingwidget()
          : Stack(
              children: [
                geoQ1(),
                LearnMore(phWidth: phonewidth, phHeight: phoneheight),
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
            ),
      bottomNavigationBar: isloading
          ? SizedBox.shrink()
          : Custombottomnavbar(
              phonewidth: phonewidth,
              phoneheight: phoneheight,
              onLeftPressed: () {
                null;
              },
              onCenterPressed: () {
                Navigator.pushNamed(context, AppRoutes.viewprofile);
              },
              onRightPressed: () {},
              onCentertcolor: Appcolors.white,
              onLeftcolor: Appcolors.Grey_2,
              onRighttcolor: Appcolors.white,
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
  const LearnMore({required this.phWidth, required this.phHeight, super.key});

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
                      child: Geologicabold(
                        'Learn more',
                        Appcolors.black,
                        14,
                        .5,
                      ),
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
                          Geologicabold("All Vehicles", Appcolors.black, 17, 0),
                          SizedBox(height: 20),
                          //! edit this to show the active car of user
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
