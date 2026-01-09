import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';

class Custombottomnavbar extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;

  final VoidCallback onLeftPressed;
  final VoidCallback onCenterPressed;
  final VoidCallback onRightPressed;

  final Color onLeftcolor;
  final Color onCentertcolor;
  final Color onRighttcolor;
  const Custombottomnavbar({
    required this.phonewidth,
    required this.phoneheight,

    required this.onLeftPressed,
    required this.onCenterPressed,
    required this.onRightPressed,

    required this.onCentertcolor,
    required this.onLeftcolor,
    required this.onRighttcolor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        phonewidth * 0.2,
        0,
        phonewidth * 0.2,
        phoneheight * 0.1,
      ), // 2. Lift it off the bottom and sides
      child: Container(
        height: 70,

        decoration: BoxDecoration(
          color: Appcolors.defBGcolor,
          borderRadius: BorderRadius.circular(40), // 3. Round the corners
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10), // Shadow position
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(10, 10, 0, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton.filled(
                iconSize: 35,
                color: Appcolors.white,
                style: IconButton.styleFrom(
                  backgroundColor: onLeftcolor, // The "fill" color
                  foregroundColor: Appcolors.defButtonColor, // The icon color
                ),
                onPressed: onLeftPressed,
                icon: Icon(Icons.home_sharp),
              ),
              IconButton.filled(
                iconSize: 35,
                color: Appcolors.white,
                style: IconButton.styleFrom(
                  backgroundColor: onCentertcolor, // The "fill" color
                  foregroundColor: Appcolors.defButtonColor, // The icon color
                ),
                onPressed: onCenterPressed,
                icon: Icon(Icons.person_2_outlined),
              ),
              IconButton.filled(
                iconSize: 35,
                color: Appcolors.white,
                style: IconButton.styleFrom(
                  backgroundColor: onRighttcolor, // The "fill" color
                  foregroundColor: Appcolors.defButtonColor, // The icon color
                ),
                onPressed: onRightPressed,
                icon: Icon(Icons.settings),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
