import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'backbutton.dart';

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

class geoQ2 extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;

  const geoQ2({required this.phoneheight, required this.phonewidth, super.key});

  @override
  Widget build(BuildContext context) {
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
}

class geoQ2_withbutton extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  final BuildContext context;
  const geoQ2_withbutton({
    required this.phoneheight,
    required this.phonewidth,
    required this.context,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: phonewidth * 1,
          height: 110,
          color: Appcolors.defBGcolor,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Stack(
                children: [
                  Center(
                    child: boldlato("geoQ", Appcolors.defButtonColor, 40, 1),
                  ),
                  Positioned(
                    right: 20,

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
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
