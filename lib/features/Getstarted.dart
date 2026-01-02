import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';

import 'package:mobile_geofencing_app/core/routes/app_routes.dart';

import 'package:mobile_geofencing_app/core/widgets/Applogo.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';

class Getstarted extends StatelessWidget {
  const Getstarted({super.key});

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Appcolors.defBGcolor,
      body: Stack(
        children: [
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
          child: Latostyle('Login', Appcolors.white, 22, 1.5),
        ),
        SizedBox(height: 5),
        Latostyle("or", Appcolors.black, 18, 0),
        SizedBox(height: 5),
        Latostyle("Create an account and register", Appcolors.black, 16, 0),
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
