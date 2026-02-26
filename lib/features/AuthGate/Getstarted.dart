import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';

import 'package:mobile_geofencing_app/core/routes/app_routes.dart';

import 'package:mobile_geofencing_app/core/widgets/Applogo.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'dart:math' as math;

class Getstarted extends StatelessWidget {
  const Getstarted({super.key});

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Appcolors.defBGcolor,
        body: Stack(
          children: [
            Positioned(
              bottom: -30,
              left: -100,
              child: Transform.rotate(
                angle: math.pi / 7,
                child: Image.asset(
                  'assets/DesPngs/Cargovroom.png',
                  width: phonewidth * 1,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),

            Positioned(
              top: phoneheight * 0.05,
              left: -40,
              child: Transform.rotate(
                angle: 0,
                child: Image.asset(
                  'assets/DesPngs/5andbike.png',
                  width: MediaQuery.of(context).size.width * 1.2,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
            Center(
              child: NEWandImprovedApplogo(
                width: 110,
                color: Appcolors.defButtonColor,
                deccolor: Appcolors.defButtonColor,
              ),
            ),
            backbutton(context, phoneheight),
            Buttons(context),
          ],
        ),
      ),
    );
  }
}

Widget Buttons(BuildContext context) {
  return SizedBox.expand(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.45),
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.login);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.defButtonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // bigger = more rounded
            ),
            padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 7),
          ),
          child: Lato('Login', Appcolors.white, 22, 1.5),
        ),
        SizedBox(height: 5),
        Lato("or", Appcolors.black, 18, 0),
        SizedBox(height: 5),
        Lato("Create an account and register", Appcolors.black, 16, 0),
        SizedBox(height: 3),
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.signup);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0), // bigger = more rounded
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          ),
          child: Text(
            'CREATE ACCOUNT',
            style: GoogleFonts.lato(
              textStyle: TextStyle(
                color: Appcolors.defButtonColor,
                fontSize: 19,
                letterSpacing: 0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
