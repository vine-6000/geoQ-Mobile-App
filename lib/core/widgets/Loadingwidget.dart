import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

class Loadingwidget extends StatefulWidget {
  const Loadingwidget({super.key});

  @override
  State<Loadingwidget> createState() => _LoadingwidgetState();
}

class _LoadingwidgetState extends State<Loadingwidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.black38,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            strokeWidth: 4.5,
            color: Appcolors.defTextColor,
            backgroundColor: Colors.transparent,
          ),
          SizedBox(height: 10),
          boldlato("Laoading...", Appcolors.white, 14, 2),
        ],
      ),
    );
  }
}
