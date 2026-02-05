import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';

Widget backbutton(BuildContext context, int phoneheight) {
  return
  // width: MediaQuery.of(context).size.width * 0.95,
  MediaQuery.removeViewInsets(
    context: context,
    removeBottom: true,
    child: Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: phoneheight < 850
            ? EdgeInsets.fromLTRB(0, 0, 15.0, 20.0)
            : EdgeInsets.fromLTRB(0, 0, 30.0, 40.0),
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
    ),
  );
}

class bluebackbutton extends StatelessWidget {
  final int phoneheight;
  const bluebackbutton({required this.phoneheight, super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery.removeViewInsets(
      context: context,
      removeBottom: true,
      child: Align(
        alignment: Alignment.bottomRight,
        child: Padding(
          padding: phoneheight < 850
              ? EdgeInsets.fromLTRB(0, 0, 15.0, 20.0)
              : EdgeInsets.fromLTRB(0, 0, 30.0, 40.0),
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
                backgroundColor: Appcolors.defBGcolor,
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
}

class Viewvehiclesbackbutton extends StatelessWidget {
  final int phoneheight;
  const Viewvehiclesbackbutton({required this.phoneheight, super.key});

  @override
  Widget build(BuildContext context) {
    return
    // width: MediaQuery.of(context).size.width * 0.95,
    MediaQuery.removeViewInsets(
      context: context,
      removeBottom: true,
      child: Align(
        alignment: Alignment.bottomRight,
        child: Padding(
          padding: phoneheight < 850
              ? EdgeInsets.fromLTRB(0, 0, 15.0, 20.0)
              : EdgeInsets.fromLTRB(0, 0, 30.0, 40.0),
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
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.homepage, // The page you want to go to
                      (Route<dynamic> route) =>
                          false, // Remove ALL previous routes
                    );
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
}
