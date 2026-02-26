import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';

import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/features/GeolistCheckingPage/Checkinglistbackend.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Checkgeofencelist extends StatefulWidget {
  final String uid;
  const Checkgeofencelist({required this.uid, super.key});

  @override
  State<Checkgeofencelist> createState() => _CheckgeofencelistState();
}

class _CheckgeofencelistState extends State<Checkgeofencelist> {
  late Stream<Map<String, dynamic>?> _userStream;

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    _userStream = getGeolist();
  }

  @override
  Widget build(BuildContext context) {
    double phonewidth = MediaQuery.of(context).size.width;
    double phoneheight = MediaQuery.of(context).size.height;
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Appcolors.lighterdefBGcolor,
        body: Stack(
          children: [
            geoQ1(),
            StreamBuilder<Map<String, dynamic>?>(
              stream: _userStream,
              builder: (context, snapshot) {
                // Hide nav bar while loading or no data

                if (snapshot.connectionState == ConnectionState.waiting ||
                    !snapshot.hasData) {
                  return Center(child: Loadingwidget());
                }
                if (snapshot.hasData && snapshot.data != null) {
                  List<MapEntry<String, dynamic>> fullList = snapshot
                      .data!
                      .entries
                      .toList();

                  // 1. Find the specific entry using firstWhereOrNull logic
                  // (Using 'where' + 'firstOrNull' is the safest way in Flutter)
                  final matchingEntries = fullList.where(
                    (entry) =>
                        entry.value['uniqueId'] == widget.uid &&
                        entry.value['status'] == "Arrived",
                  );

                  // 2. Determine if the user was found
                  bool isUserInside = matchingEntries.isNotEmpty;

                  // 3. Get the data only if they are inside, otherwise use a default map
                  Map<String, dynamic> dataofuser = isUserInside
                      ? Map<String, dynamic>.from(matchingEntries.first.value)
                      : {};

                  String uid = dataofuser['uniqueId'] ?? "null";
                  String arrivetime = dataofuser['enteredTime'] ?? "null";

                  String platenum;
                  String carbrand;
                  String carcolor;

                  if (dataofuser['activecar'] == null) {
                    platenum = "No data";
                    carbrand = "No data";
                    carcolor = "No data";
                  } else {
                    platenum = dataofuser['activecar']['Platenumber'];
                    carbrand = dataofuser['activecar']['vehicleBrand'];
                    carcolor = dataofuser['activecar']['vehicleColor'];
                  }

                  return Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: phonewidth * 0.12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Geologicasemibold(
                              isUserInside
                                  ? "You can be seen!"
                                  : "You are not seen!",
                              Appcolors.defButtonColor,
                              20,
                              0,
                            ),
                            SizedBox(width: 15),
                            Icon(
                              isUserInside
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              size: 34,
                              color: Appcolors.defButtonColor,
                            ),
                          ],
                        ),
                      ),
                      isUserInside
                          ? DisplayedInfo(
                              isUserInside: isUserInside,
                              phwidth: phonewidth,
                              phwheight: phoneheight,
                              uid: uid,
                              plateNumber: platenum,
                              carBrand: carbrand,
                              carColor: carcolor,
                              arrivalTime: arrivetime,
                            )
                          : SizedBox.shrink(),

                      Center(
                        child: InformTheKiosk(
                          isUserInside: isUserInside,
                          userId: widget.uid,
                        ),
                      ),

                      Positioned(
                        bottom:
                            phoneheight *
                            0.185, // Adjust these to get your "cut off" look
                        right: phonewidth * 0.16,

                        child: Image.asset(
                          "assets/DesPngs/Cargovroom.png",
                          width:
                              phonewidth *
                              0.65, // Slightly wider than its container
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  );

                  //  return SizedBox.shrink();
                }
                return Center(
                  child: Lato("SOMETHING WENT WRONG", Appcolors.black, 20, 0),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class DisplayedInfo extends StatefulWidget {
  final double phwidth;
  final double phwheight;
  final bool isUserInside;

  final String uid;
  final String plateNumber;
  final String carBrand;
  final String carColor;
  final String arrivalTime;

  const DisplayedInfo({
    required this.phwheight,
    required this.phwidth,
    required this.isUserInside,
    required this.uid,
    required this.plateNumber,
    required this.carBrand,
    required this.carColor,
    required this.arrivalTime,

    super.key,
  });

  @override
  State<DisplayedInfo> createState() => _DisplayedInfoState();
}

class _DisplayedInfoState extends State<DisplayedInfo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: widget.phwheight * 0.11,
        left: widget.phwheight * 0.017,
      ),
      child: (widget.plateNumber != "No data")
          ? Container(
              width: widget.phwidth * 0.93,
              height: 190,
              decoration: BoxDecoration(
                color: Appcolors.white,
                //boxShadow: ,
                border: Border.all(color: Appcolors.Grey_1),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 3,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),

              child: SizedBox.expand(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(height: 20),
                    Container(
                      width: widget.phwidth * 0.85,
                      height: 150,
                      color: Colors.transparent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Lato(
                            "Info Being Displayed",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          Divider(
                            color: Colors.black,
                            thickness: 2, // How thick the line is
                            indent: 0, // Empty space to the left
                            endIndent: 0, // Empty space to the right
                          ),
                          Lato(
                            "User ID: ${widget.uid}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          SizedBox(height: 4),
                          Lato(
                            "Plate Number: ${widget.plateNumber}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          SizedBox(height: 4),
                          Lato(
                            "Car Brand: ${widget.carBrand}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          SizedBox(height: 4),
                          Lato(
                            "Car Color: ${widget.carColor}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          SizedBox(height: 4),
                          Lato(
                            "Arrival Time: ${widget.arrivalTime}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Container(
              width: widget.phwidth * 0.93,
              height: 190,
              decoration: BoxDecoration(
                color: Appcolors.white,
                //boxShadow: ,
                border: Border.all(color: Appcolors.Grey_1),
                borderRadius: BorderRadius.circular(20),
              ),

              child: SizedBox.expand(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(height: 20),
                    Container(
                      width: widget.phwidth * 0.85,
                      height: 150,
                      color: Colors.transparent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Lato(
                            "Info Being Displayed",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          Divider(
                            color: Colors.black,
                            thickness: 2, // How thick the line is
                            indent: 0, // Empty space to the left
                            endIndent: 0, // Empty space to the right
                          ),
                          Lato(
                            "User ID: ${widget.uid}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          SizedBox(height: 4),
                          Lato(
                            "Arrival Time: ${widget.arrivalTime}",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          SizedBox(height: 20),
                          Lato(
                            "You dont have an active car at this moment",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                          Lato(
                            "Please select an active vehicle in the Home Page",
                            Appcolors.black,
                            15,
                            0.2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class InformTheKiosk extends StatefulWidget {
  final bool isUserInside;
  final String userId;
  const InformTheKiosk({
    required this.isUserInside,
    required this.userId,
    super.key,
  });

  @override
  State<InformTheKiosk> createState() => _InformTheKioskState();
}

class _InformTheKioskState extends State<InformTheKiosk> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 2. Display a different UI based on the match
        Icon(
          widget.isUserInside ? Icons.check_circle : Icons.error,
          color: Appcolors.defButtonColor,
          size: 80,
        ),
        Lato(
          widget.isUserInside
              ? "You are listed in the Kiosk!"
              : "You are not listed in the Kiosk!",
          Appcolors.black,
          20,
          0,
        ),
        const SizedBox(height: 10),
        Text(
          "Searching for: ${widget.userId}",
          style: TextStyle(color: Appcolors.defButtonColor),
        ),
        const SizedBox(height: 30),

        SizedBox(
          width: 200,
          height: 50,
          child: FloatingActionButton(
            onPressed: () async {
              String? errmessage = await informkiosk(widget.userId);
              if (errmessage == null) {
                showBeautifulSnackBar(
                  context,
                  message: "Info succesffuly displayed",
                  type: SnackBarType.success,
                );
              } else if (errmessage ==
                  "You are already displayed in the kiosk") {
                showBeautifulSnackBar(
                  context,
                  message: errmessage,
                  type: SnackBarType.info,
                );
              } else {
                showBeautifulSnackBar(
                  context,
                  message: errmessage,
                  type: SnackBarType.error,
                );
              }
            },
            backgroundColor: Appcolors.defButtonColor, // Your custom color
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15), // Makes it a "squircle"
              side: BorderSide(color: Colors.white, width: 2), // Adds a border
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.public, color: Colors.white),
                SizedBox(width: 10),
                Geologicasemibold("Inform Kiosk", Appcolors.white, 15, 0),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
