import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

Widget geoQ1() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: boldlato("geoQ", Appcolors.defButtonColor, 40, 1),
        ),
      ],
    ),
  );
}

Widget geoQ2(int phonewidth, int phoneheight) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.end,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Container(
        width: phonewidth * 1,
        height: phoneheight * 0.12,
        color: Appcolors.defBGcolor,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: boldlato("geoQ", Appcolors.defButtonColor, 40, 1),
          ),
        ),
      ),
    ],
  );
}
