import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';

class Refreshbutton extends StatelessWidget {
  final int phoneheight;
  final Future<void> Function() onRefresh;

  const Refreshbutton({
    required this.phoneheight,
    required this.onRefresh,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Padding(
        padding: phoneheight < 850
            ? EdgeInsets.fromLTRB(15.0, 0, 0, 20.0)
            : EdgeInsets.fromLTRB(30.0, 0, 0, 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Refresh",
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
                onPressed: () async {
                  await onRefresh();
                },
                icon: Icon(
                  Icons.refresh_outlined,
                  color: Appcolors.defButtonColor,
                  size: 33,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
