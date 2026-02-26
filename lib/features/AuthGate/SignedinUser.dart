import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';

import '../../core/routes/app_routes.dart';
import '../../core/Decoration/Colors.dart';
import '../../core/widgets/Applogo.dart';

final String currentAppVersion = "0.3.0";

class Signedinpage extends StatefulWidget {
  const Signedinpage({super.key});

  @override
  State<Signedinpage> createState() => _SignedinpageState();
}

class _SignedinpageState extends State<Signedinpage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getusername();
    });
  }

  Future<void> getusername() async {
    User? user = FirebaseAuth.instance.currentUser;

    final snapshot = await DatabaseService().readData(
      "Users/${user!.uid}/displayName",
    );

    if (snapshot != null) {
      username = snapshot.value.toString();
    }

    setState(() {});
  }

  String? username = "unknown";

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Appcolors.white,
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              geoQ2(phonewidth: phonewidth, phoneheight: phoneheight),
              MidWidgets(phoneheight: phoneheight),
              Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).size.height * 0.2,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                child: Welcomeback(
                  phoneheight: phoneheight,
                  phonewidth: phonewidth,
                  username: username!,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MidWidgets extends StatelessWidget {
  final int phoneheight;
  final int? phonewidth;
  const MidWidgets({required this.phoneheight, this.phonewidth, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: phoneheight * 0.17),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,

        children: [
          NEWandImprovedApplogo(
            width: 110.0,
            color: Appcolors.defButtonColor,
            deccolor: Appcolors.defButtonColor,
          ),

          Image.asset("assets/DesPngs/2Cars.png", width: 220),
          Geologicaplain("Queue with ease", Appcolors.black, 20, 0),
          Container(
            width: 80,
            height: 80,

            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Center(
              child: IconButton(
                onPressed: () async {
                  // await FirebaseAuth.instance.currentUser?.delete();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.hpAndLocGate,
                    (Route<dynamic> route) => false,
                  );
                },
                icon: Icon(
                  Icons.arrow_circle_right,
                  color: Appcolors.defButtonColor,
                  size: 60,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Welcomeback extends StatelessWidget {
  final int phoneheight;
  final int phonewidth;

  final String username;
  const Welcomeback({
    required this.phoneheight,
    required this.phonewidth,
    required this.username,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: phonewidth * 1,
      height: 150,
      color: Appcolors.defBGcolor,
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            boldlato("Welcome back!", Appcolors.defButtonColor, 24, 1),
            boldlato(username, Appcolors.defButtonColor, 24, 1),
          ],
        ),
      ),
    );
  }
}
