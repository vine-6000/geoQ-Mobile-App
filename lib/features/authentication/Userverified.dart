import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'EmailVerification.dart';

class Verified extends StatelessWidget {
  const Verified({super.key});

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
            topBanner(phWidth: phonewidth, phHeight: phoneheight),
            widgetsincenter(phWidth: phonewidth, phHeight: phoneheight),
            Padding(
              padding: EdgeInsets.only(bottom: phoneheight * 0.05),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  "assets/DesPngs/3guysatcar.png",
                  width: phonewidth * 0.6,
                ),
              ),
            ),

            geoQ1(),

            backbutton(context, phoneheight),
          ],
        ),
      ),
    );
  }
}

class widgetsincenter extends StatelessWidget {
  final int phWidth;
  final int phHeight;
  const widgetsincenter({
    required this.phWidth,
    required this.phHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          verifiedemailLogo(phWidth: phWidth, phHeight: phHeight),
          boldlato("Account Verification", Appcolors.defButtonColor, 26, 0.2),
          boldlato("COMPLETE!", Appcolors.defButtonColor, 26, 0.2),
          SizedBox(height: phHeight * 0.06),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.hpAndLocGate,
                (route) => false, // Remove ALL previous routes
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.defButtonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  30,
                ), // bigger = more rounded
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
            ),
            child: Lato('Continue', Appcolors.defTextfieldBGcolor, 18, 1.5),
          ),
        ],
      ),
    );
  }
}

class verifiedemailLogo extends StatelessWidget {
  final int phWidth;
  final int phHeight;
  const verifiedemailLogo({
    required this.phWidth,
    required this.phHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 250,

      child: Stack(
        children: [
          Center(
            child: CircleAvatar(
              radius: phWidth * 0.27,
              backgroundColor: Appcolors.white,
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            child: Text("✉", style: TextStyle(fontSize: 150)),
          ),

          Positioned(
            bottom: 20,
            right: 20,
            child: Icon(Icons.verified, size: 140, color: Colors.lightBlue),
          ),
        ],
      ),
    );
  }
}
