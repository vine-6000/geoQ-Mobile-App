import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

Widget helloWelcomebanner(int phonewidth, int phoneheight) {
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
              HammersmithOne("Hello!", Appcolors.defButtonColor, 30, 1),
              HammersmithOne("Welcome", Appcolors.defButtonColor, 30, 1),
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

Widget helloWelcomebanner2(int phonewidth, int phoneheight) {
  return Container(
    width: phonewidth.toDouble(),
    height: phoneheight * 0.12,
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HammersmithOne("Hello, ", Appcolors.defButtonColor, 30, 0),
              HammersmithOne("Welcome!", Appcolors.defButtonColor, 30, 0),
            ],
          ),
        ),
      ],
    ),
  );
}
