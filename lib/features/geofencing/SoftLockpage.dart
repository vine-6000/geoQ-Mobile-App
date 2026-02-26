import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';
import 'package:permission_handler/permission_handler.dart';

class softLockScreen extends StatefulWidget {
  const softLockScreen({super.key});

  @override
  State<softLockScreen> createState() => _softLockScreenState();
}

class _softLockScreenState extends State<softLockScreen> {
  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Appcolors.lighterdefBGcolor,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset(
                      "assets/DesPngs/CarWithLocation.png",
                      width:
                          phonewidth * 1, // Slightly wider than its container
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                HammersmithOne("Oops!", Appcolors.black, 40, 1),
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    "Geofencing requires 'Allow all the time' location access. Please enable it in settings to continue.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Appcolors.defButtonColor),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.defButtonColor,
                    foregroundColor: Appcolors.white,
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
                  onPressed: () => openAppSettings(),
                  child: Lato("Open App Settings", Appcolors.white, 15, 0.2),
                ),
              ],
            ),
          ),
          geoQ2(phoneheight: phoneheight, phonewidth: phonewidth),
        ],
      ),
    );
  }
}
