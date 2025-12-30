import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

Widget backbutton(BuildContext context, int phoneheight) {
  return SizedBox.expand(
    // width: MediaQuery.of(context).size.width * 0.95,
    child: Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: phoneheight < 850 ?  EdgeInsets.fromLTRB(0, 0, 15.0, 20.0):  EdgeInsets.fromLTRB(0, 0, 30.0, 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Back",
              style: TextStyle(
                color: Appcolors.defButtonColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            CircleAvatar(
              radius: 25,
              backgroundColor: Appcolors.white,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Appcolors.defButtonColor,
                  size: 33,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget geoQ() {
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
