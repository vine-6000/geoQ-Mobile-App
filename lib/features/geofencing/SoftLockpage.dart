import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Widget softLockScreen() {
  return Scaffold(
    backgroundColor: Colors.white,
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.location_on, size: 80, color: Colors.red),
          const Text(
            "Action Required",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Geofencing requires 'Allow all the time' location access. Please enable it in settings to continue.",
              textAlign: TextAlign.center,
            ),
          ),
          ElevatedButton(
            onPressed: () => openAppSettings(),
            child: const Text("Open App Settings"),
          ),
        ],
      ),
    ),
  );
}