import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

import '../../core/Decoration/Colors.dart';
import '../../core/widgets/Applogo.dart';
import 'package:flutter/gestures.dart';
import '../../core/routes/app_routes.dart';
import 'dart:math' as math;

class Oppenningpage extends StatefulWidget {
  const Oppenningpage({super.key});

  @override
  State<Oppenningpage> createState() => _OppenningpageState();
}

class _OppenningpageState extends State<Oppenningpage> {
  @override
  Widget build(BuildContext context) {
    double pheight = MediaQuery.of(context).size.height;
    double pwidth = MediaQuery.of(context).size.width;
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
                  width: pwidth * 1,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),

            Positioned(
              top: pheight * 0.05,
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
                width: 110.0,
                color: Appcolors.defButtonColor,
                deccolor: Appcolors.defButtonColor,
              ),
            ),

            Center(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).size.height * 0.2,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Getstatedbutton(),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),

                    Aboutus(),
                    SizedBox(height: 15),
                    Termsofuse(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Getstatedbutton extends StatelessWidget {
  const Getstatedbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.getstarted);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.defButtonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5), // bigger = more rounded
        ),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      ),
      child: Text(
        'Get Started',
        style: GoogleFonts.lato(
          textStyle: TextStyle(
            color: Appcolors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class Aboutus extends StatelessWidget {
  const Aboutus({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        aboutUsDialog(context);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.defButtonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5), // bigger = more rounded
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      ),
      child: Text(
        'About us',
        style: GoogleFonts.lato(
          textStyle: TextStyle(
            color: Appcolors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class Termsofuse extends StatelessWidget {
  const Termsofuse({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectableText.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Terms Of Use and Privacy Policies',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                dialog(context);
              },
          ),
        ],
      ),
    );
  }
}

dialog(BuildContext context) {
  bool isChecked = false; // Local state for the checkbox

  return AwesomeDialog(
    context: context,
    dialogBackgroundColor: Appcolors.white,
    dialogType: DialogType.noHeader,
    animType: AnimType.leftSlide,
    dismissOnTouchOutside: false,
    dismissOnBackKeyPress: false,
    width: MediaQuery.of(context).size.width * 0.95, // Responsive width
    body: StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lato("Terms & Conditions", Appcolors.black, 20, 0),
              const Divider(),
              SizedBox(
                height: 230, // Fixed height for the scrollable area
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Termsandconditionsstyle(
                        "The geoQ is developed for academic research purposes as part of a Grade 12 Capstone Project. Participation in this study will be fully voluntary.\n\n"
                        "By creating an account and using this application, you will agree to the following terms and conditions:\n\n"
                        "1. Data Collection\n\n"
                        "Upon registration, this application will collect your:\n\n"
                        "• Email Address – for account identification and authentication purposes.\n"
                        "• Password – user passwords will be handled by firebase authentication and are securely encrypted and only used for logins. The passwords cannot be viewed by the research team.\n"
                        "• Vehicle Information (e.g. Car model, plate number, and color) - used to identify the participant's vehicle within the queue management system and to display pick-up information unto the kiosk monitor during dismissal times.\n\n"
                        "2. Location Services and Geofence Detection\n\n"
                        "A geofence refers to a virtual geographic boundary established around a specific physical location. This application will use location services to detect when a registered user enters the 200-meter geofence perimeter around the school.\n\n"
                        "Access to location services will be used for the following:\n"
                        "• Detection of arrival within the designated school perimeter\n"
                        "• Recording of arrival timestamps\n"
                        "• Analyzing the efficiency of the queueing system for research purposes\n\n"
                        "This system does not track people outside of the 200-meter school perimeter. Location detection only happens around the perimeter of the school and when the current application is running, specifically during school dismissal hours.\n\n"
                        "The application does not maintain any form of historical location records. Only required geofence detection information is stored for analysis purposes (timestamp of entry, etc.).\n\n"
                        "3. Use of Collected Data\n\n"
                        "All collected data will ensure that:\n"
                        "• It is only used for purposes of the academic research\n"
                        "• It is only made accessible to the research team\n"
                        "• Data will be stored securely within a Protected Database (firebase authentication)\n"
                        "• Every data will not be shared, sold, or disclosed to any third parties\n\n"
                        "4. Voluntary Participation\n\n"
                        "Participation is voluntary. A subject may leave the study at any given time. On request, a corresponding data set can be removed from the system.",
                        Appcolors.black,
                        15,
                        0.2,
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              // Checkbox Section
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  Expanded(
                    child: Termsandconditionsstyle(
                      "I have read and agree to the following terms and conditions.",
                      Appcolors.black,
                      13,
                      0,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Exit"),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isChecked ? Colors.blue : Colors.grey,
                    ),
                    onPressed: isChecked
                        ? () {
                            // Handle Agreement Logic Here
                            Navigator.pop(context);
                          }
                        : null, // Disables button if not checked
                    child: Text("Accept"),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  )..show();
}

aboutUsDialog(BuildContext context) {
  return AwesomeDialog(
    dialogBackgroundColor: Appcolors.white,
    context: context,
    dialogType: DialogType.noHeader,
    animType: AnimType.scale,
    width: MediaQuery.of(context).size.width * 0.97,
    body: Column(
      children: [
        // Header Section with an Icon
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
          ),
          child: Column(
            children: [
              const Icon(Icons.groups_rounded, size: 50, color: Colors.blue),
              const SizedBox(height: 10),
              Lato("About geoQ", Appcolors.black, 22, 1),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Team Tag
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Grade 12 Capstone Team",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Main Description
              Termsandconditionsstyle(
                "We are a team of eight Grade 12 students. With our skills, we have built a mobile application that features geofencing that automatically detects cars.",
                Appcolors.black,
                15,
                0.2,
              ),
              const SizedBox(height: 15),

              // Mission Statement Box
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_outline, color: Colors.orange),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Termsandconditionsstyle(
                        "We aim to demonstrate how technology benefits students, parents, and school institutions.",
                        Appcolors.black,
                        14,
                        0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Close Button
        Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Close",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    ),
  )..show();
}
