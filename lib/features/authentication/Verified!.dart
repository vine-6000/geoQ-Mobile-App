import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'EmailVerification.dart';

class Verified extends StatelessWidget {
  const Verified({super.key});

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Appcolors.defBGcolor,
      body: Stack(
        children: [
          topBanner(context, phonewidth, phoneheight),
          widgetsincenter(context, phonewidth, phoneheight),

          backbutton(context, phoneheight),
        ],
      ),
    );
  }
}

Widget widgetsincenter(BuildContext context, int phWidth, int phHeight) {
  return SizedBox.expand(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        verifiedemailLogo(context, phWidth, phHeight),
        boldlato("Account Verification", Appcolors.defButtonColor, 26, 0.2),
        boldlato("COMPLETE!", Appcolors.defButtonColor, 26, 0.2),
        SizedBox(height: phHeight * 0.06),
        ElevatedButton(
          onPressed: () {
           Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.homepage,
              (route) => false, // Remove ALL previous routes
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.defButtonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // bigger = more rounded
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
          ),
          child: Latostyle('Continue', Appcolors.defTextfieldBGcolor, 18, 1.5),
        ),
      ],
    ),
  );
}

Widget verifiedemailLogo(BuildContext context, int phWidth, int phHeight) {
  return Container(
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
          child: Icon(Icons.verified, size: 140),
        ),
      ],
    ),
  );
}
