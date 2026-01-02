import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';

import 'package:firebase_auth/firebase_auth.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Appcolors.white,
      body: Stack(children: [Topbanner(phonewidth, phoneheight), geoQ()]),
    );
  }
}

Widget Topbanner(int phonewidth, int phoneheight) {
  return Container(
    width: phonewidth.toDouble(),
    height: phoneheight * 0.17,
    decoration: BoxDecoration(
      color: Appcolors.defBGcolor,
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(15),
        bottomRight: Radius.circular(15),
      ),
    ),
    child: Stack(
      children: [
        Positioned(
          left: phonewidth * 0.05,
          bottom: phonewidth * 0.03,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              boldlato("Hello!", Appcolors.defButtonColor, 30, 1),
              boldlato("Welcome", Appcolors.defButtonColor, 30, 1),
            ],
          ),
        ),
        Positioned(
          right: phonewidth * 0.05,
          bottom: phonewidth * 0.07,
          child: CircleAvatar(
            backgroundColor: Appcolors.white,
            radius: 25,
            child: Icon(
              Icons.home_rounded,
              size: 40,
              color: Appcolors.defButtonColor,
            ),
          ),
        ),
      ],
    ),
  );
}

class HelloUser extends StatefulWidget {
  const HelloUser({super.key});

  @override
  State<HelloUser> createState() => _HelloUserState();
}

class _HelloUserState extends State<HelloUser> {
  String? displayname;
  String? email;

  @override
  void initState() {
    getuserauthdata();
    super.initState();
  }

  Future<void> getuserauthdata() async {
    final User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      displayname = user.displayName;
      email = user.email;
    } else {
      showBeautifulSnackBar(
        context,
        message: "Something went wrong loading the data",
        type: SnackBarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();

    return Align(
      alignment: AlignmentGeometry.center,
      child: Container(
        width: phonewidth * 0.85,
        height: phoneheight * 0.2,
        color: Appcolors.defButtonColor,

        child: Column(
          children: [
            Poppinstyle("Hello! $displayname", Appcolors.white, 20, 0),
            Poppinstyle("Your email is! $email", Appcolors.white, 20, 0),
          ],
        ),
      ),
    );
  }
}
