import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/core/widgets/refreshbutton.dart';
import 'CarBackend.dart';
import 'dart:math' as math;

class ViewuserCars extends StatefulWidget {
  const ViewuserCars({super.key});

  @override
  State<ViewuserCars> createState() => _ViewuserCarsState();
}

class _ViewuserCarsState extends State<ViewuserCars> {
  String username = "no user";
  int amountCarsToGenerate = 0;
  Map<dynamic, dynamic> cars = {};
  late Stream<DataSnapshot?> _userStream;

  @override
  void initState() {
    super.initState();

    _userStream = DatabaseService().streamData(
      "Users/${FirebaseAuth.instance.currentUser!.uid}",
    );
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Appcolors.lighterdefBGcolor,

        body: StreamBuilder<DataSnapshot?>(
          stream: _userStream, // Your stream here
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Loadingwidget();
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            if (snapshot.hasData && snapshot.data!.value != null) {
              final value = snapshot.data!.value;
              if (value is! Map)
                return Center(child: Text("Invalid data format"));

              final myData = Map<String, dynamic>.from(value);

              User? currentUser = FirebaseAuth.instance.currentUser;
              String displayName =
                  (currentUser?.displayName != null &&
                      currentUser!.displayName!.isNotEmpty)
                  ? currentUser.displayName!.split(' ').first
                  : "User";
              print("EDITED USER NAME: $displayName");

              // SAFE PARSING:
              final carsData = myData['userCars'] != null
                  ? Map<dynamic, dynamic>.from(myData['userCars'])
                  : {};

              int count = carsData.length;

              if (count == 0) {
                return Stack(
                  children: [
                    Donthavecaryet(
                      phonewidth: phonewidth,
                      phoneheight: phoneheight,
                    ),
                    Positioned(
                      bottom: phoneheight * 0.15,
                      left: 30,
                      child: Registerfirstcarbutton(),
                    ),
                    backbutton(context, phoneheight),
                    VehicleBanner(
                      phonewidth: phonewidth,
                      phoneheight: phoneheight,
                      username: displayName,
                    ),
                    Positioned(
                      top:
                          -phoneheight *
                          0.26, // Adjust these to get your "cut off" look
                      right: -120,

                      child: Image.asset(
                        "assets/DesPngs/SoloCar.png",
                        width:
                            phonewidth * 1, // Slightly wider than its container
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                );
              }

              return Stack(
                children: [
                  ListofCars(
                    cars: carsData, // Pass the safely parsed map
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                    amountCarsToGenerate: count,
                  ),
                  Positioned(
                    bottom: phoneheight * 0.15,
                    left: 30,
                    child: Addcarbutton(),
                  ),
                  backbutton(context, phoneheight),
                  VehicleBanner(
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                    username: displayName,
                  ),
                  Positioned(
                    top:
                        -phoneheight *
                        0.26, // Adjust these to get your "cut off" look
                    right: -120,

                    child: Image.asset(
                      "assets/DesPngs/SoloCar.png",
                      width:
                          phonewidth * 1, // Slightly wider than its container
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              );
            }

            // If we reach here, snapshot.data!.value is null (User node doesn't exist at all)
            return Center(child: Text("User profile not found in database."));
          },
        ),
      ),
    );
  }
}

class Donthavecaryet extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  const Donthavecaryet({
    required this.phonewidth,
    required this.phoneheight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          boldlato("It appears you don't have any", Appcolors.black, 22, 0),
          boldlato("registered cars yet", Appcolors.black, 22, 0),
          SizedBox(height: 10),
          Lato("Would you like to register one?", Appcolors.black, 17, 0),
        ],
      ),
    );
  }
}

class Registerfirstcarbutton extends StatefulWidget {
  const Registerfirstcarbutton({super.key});

  @override
  State<Registerfirstcarbutton> createState() => _RegisterfirstcarbuttonState();
}

class _RegisterfirstcarbuttonState extends State<Registerfirstcarbutton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    // 1. Setup the controller (duration is the speed of the flicker)
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    // 2. Define the color range
    _colorAnimation = ColorTween(
      begin: Appcolors.defBGcolor,
      end: Colors.white,
    ).animate(_controller);

    // 3. Make it repeat back and forth
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose(); // Always clean up controllers!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.addcars);
          },
          style: ElevatedButton.styleFrom(
            // Use the animated value here
            backgroundColor: _colorAnimation.value,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          ),
          child: Geologicaplain(
            '+ Register first car',
            Appcolors.black,
            18,
            .5,
          ),
        );
      },
    );
  }
}

class VehicleBanner extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  final String username;
  const VehicleBanner({
    required this.phonewidth,
    required this.phoneheight,
    required this.username,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: phoneheight * 0.07),
      child: Container(
        height: 93,
        width: phonewidth * 0.8,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          color: Appcolors.defBGcolor,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  HammersmithOne("Vehicles", Appcolors.defButtonColor, 40, 0),
                  Geologica(
                    "All of $username's Vehicles",
                    Appcolors.black,
                    16.5,
                    0,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListofCars extends StatefulWidget {
  final int phonewidth;
  final int phoneheight;
  final int amountCarsToGenerate;
  final Map<dynamic, dynamic> cars;
  const ListofCars({
    required this.phonewidth,
    required this.phoneheight,
    required this.amountCarsToGenerate,
    required this.cars,
    super.key,
  });

  @override
  State<ListofCars> createState() => _ListofCarsState();
}

class _ListofCarsState extends State<ListofCars> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, widget.phoneheight * 0.25, 10, 0),
      child: SizedBox(
        width: widget.phonewidth * 0.9,
        height: widget.phoneheight * 0.5,

        child: ListView.builder(
          padding: EdgeInsets.zero, // <--- Add this line to remove the top gap

          itemCount:
              widget.amountCarsToGenerate, // Specifies the number of items
          itemBuilder: (context, index) {
            Map<dynamic, dynamic> cardatavalue =
                widget.cars.values.elementAt(index) as Map<dynamic, dynamic>;

            // Generates a number between 1 and 3
            int randomNumber = math.Random().nextInt(3) + 1;

            // Builds the widget for each visible item
            return Car(
              carLogodisplay: randomNumber,
              cartype: cardatavalue["vehicleType"] ?? "Unknown",
              carcolor: cardatavalue["vehicleColor"] ?? "Unknown",
              carmodel: cardatavalue["vehicleModel"] ?? "Unknown",
              carbrand: cardatavalue["vehicleBrand"] ?? "Unknown",
              platenumber: widget.cars.keys.elementAt(index).toString(),
            );
          },
        ),
      ),
    );
  }
}

class Addcarbutton extends StatelessWidget {
  const Addcarbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.addcars);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.defBGcolor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // bigger = more rounded
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      ),
      child: Geologicaplain('+ Additional car', Appcolors.black, 18, .5),
    );
  }
}

class Car extends StatefulWidget {
  final String cartype;
  final String carcolor;
  final String carmodel;
  final String carbrand;
  final String platenumber;
  final int carLogodisplay;

  const Car({
    required this.cartype,
    required this.carcolor,
    required this.carmodel,
    required this.carbrand,
    required this.platenumber,
    required this.carLogodisplay,
    super.key,
  });

  @override
  State<Car> createState() => _CarState();
}

class _CarState extends State<Car> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Container(
        width: 300,
        height: 120,

        decoration: BoxDecoration(
          color: Appcolors.defButtonColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 100,
              height: 120,
              color: Colors.transparent,
              child: Center(
                child: Stack(
                  children: [
                    (widget.carLogodisplay == 1)
                        ? Positioned(
                            left: -70,
                            bottom: 0,
                            child: Image.asset(
                              "assets/DesPngs/FrontfacingCar.png",
                              width: 200,
                            ),
                          )
                        : (widget.carLogodisplay == 2)
                        ? Positioned(
                            left: -50,
                            bottom: 10,
                            child: Image.asset(
                              "assets/DesPngs/SideFacingCar.png",
                              width: 150,
                            ),
                          )
                        : (widget.carLogodisplay == 3)
                        ? Positioned(
                            left: -60,
                            bottom: 10,
                            child: Image.asset(
                              "assets/DesPngs/TopSideFacingCar.png",
                              width: 150,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
            SizedBox(width: 20),
            // expanded takes up exactly as much room as the text needs.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Geologicaboldnotalic(widget.cartype, Appcolors.white, 20, 0),
                  SizedBox(width: 5),
                  Geologicaplain(widget.carcolor, Appcolors.white, 18, 0),
                  SizedBox(width: 5),
                  Geologicaplain(
                    "${widget.carbrand}: ${widget.carmodel}",
                    Appcolors.white,
                    18,
                    0,
                  ),
                  SizedBox(height: 5),
                  Geologicaboldnotalic(
                    widget.platenumber,
                    Appcolors.white,
                    16,
                    0,
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),

            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 30,
                  width: 70,
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint(
                        "Pressed car with plate num ${widget.platenumber}",
                      );
                      Navigator.pushNamed(
                        context,
                        AppRoutes.editCarUi,
                        arguments: widget.platenumber,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // bigger = more rounded
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 0,
                      ),
                    ),
                    child: Geologicabold(
                      ' edit ',
                      Appcolors.defButtonColor,
                      14,
                      .5,
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () {
                      showDeleteDialog(context, widget.platenumber);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // bigger = more rounded
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                    ),
                    child: Geologicabold(
                      'remove',
                      Appcolors.defButtonColor,
                      14,
                      .5,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 15),
          ],
        ),
      ),
    );
  }
}

void showDeleteDialog(BuildContext context, String platenumber) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.infoReverse, // Orange warning icon
    animType: AnimType.bottomSlide, // Slides up from bottom
    headerAnimationLoop: false,

    barrierColor: Colors.black54,
    title: 'Are you sure?',
    desc:
        "Clicking yes will permanently delete this car's information ($platenumber).",

    // Customize the "Cancel" button
    btnCancelOnPress: () {
      debugPrint("Delete cancelled");
    },
    btnCancelText: "No, keep it",

    // Customize the "Confirm" button
    btnOkOnPress: () async {
      //check if this is his Active Vehicle
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final snapshot = await DatabaseService().readData(
          "Users/${user.uid}/activeVehicle",
        );

        String activeVehicle;

        if (snapshot != null && snapshot.value != null) {
          activeVehicle = snapshot.value as String;
        } else {
          activeVehicle = "No vehicle";
        }

        if (platenumber == activeVehicle) {
          deleteActiveCarDialog(context, platenumber, user.uid);
        } else {
          // 1. Call your delete function
          String? errmessage = await deleteusercar(platenumber);
          if (errmessage != null) {
            showBeautifulSnackBar(
              context,
              message: errmessage,
              type: SnackBarType.error,
            );
          } else {
            showBeautifulSnackBar(
              context,
              message: "Succesfully deleted user data",
              type: SnackBarType.success,
            );
            debugPrint("Car deleted successfully");
          }
        }
      }
    },
    btnOkText: "Yes, delete it",
    btnOkColor: Colors.red, // Makes the "Yes" button red for danger
  ).show();
}

void deleteActiveCarDialog(
  BuildContext context,
  String platenumber,
  String userId,
) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.infoReverse, // Orange warning icon
    animType: AnimType.bottomSlide, // Slides up from bottom
    headerAnimationLoop: false,
    customHeader: Icon(
      Icons.delete_forever,
      size: 80,
      color: Colors.red.shade700,
    ),
    barrierColor: Colors.black54,
    title: 'Are you sure?',
    desc:
        "This car is currently your active vehicle, deleting it would require you to select a new active Vehicle.",

    // Customize the "Cancel" button
    btnCancelOnPress: () {
      debugPrint("Delete cancelled");
    },
    btnCancelText: "No, keep it",

    // Customize the "Confirm" button
    btnOkOnPress: () async {
      DatabaseService().updateData(
        path: "Users/$userId",
        data: {"activeVehicle": "none"},
      );
      // 1. Call your delete function
      String? errmessage = await deleteusercar(platenumber);

      if (errmessage != null) {
        showBeautifulSnackBar(
          context,
          message: errmessage,
          type: SnackBarType.error,
        );
      } else {
        showBeautifulSnackBar(
          context,
          message: "Succesfully deleted user data",
          type: SnackBarType.success,
        );
      }

      debugPrint("Car deleted successfully");
    },
    btnOkText: "Yes, delete it",
    btnOkColor: Colors.red, // Makes the "Yes" button red for danger
  ).show();
}
