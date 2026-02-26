import 'package:flutter/widgets.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mobile_geofencing_app/features/geofencing/geofenceSetup.dart';

import 'package:mobile_geofencing_app/features/geofencing/SoftLockpage.dart';
import 'Home/Homepage.dart';

class HpAndLocGate extends StatefulWidget {
  const HpAndLocGate({super.key});

  @override
  State<HpAndLocGate> createState() => _HpAndLocGateState();
}

class _HpAndLocGateState extends State<HpAndLocGate>
    with WidgetsBindingObserver {
  bool isLocationAlwaysGranted = false;
  bool geofenceInitialized = false;

  @override
  void initState() {
    super.initState();

    //waits for the UI to finish building before running
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sendReqPermission();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    //!app is visible, in the foreground, and interactive.
    //!When app is oppened back up
    if (state == AppLifecycleState.resumed) {
      // once kabalik ng user from Settings, Re-check permission.
      _checkInitialPermission();
    }
  }

  Future<void> _checkInitialPermission() async {
    final status = await Permission.locationAlways.status;

    if (status.isGranted) {
      setState(() {
        isLocationAlwaysGranted = true;
      });
      // Only initialize geofence now
      if (!geofenceInitialized) {
        geofenceInitialized = true;
        debugPrint("❌SET UP GEOFENCE SHOULD HAVE BEEN CALLED BY NOW!❌");
        await setupGeofencing();
      }
    }
  }

  Future<void> sendReqPermission() async {
    PermissionStatus status = await Permission.location.request();

    //if User didnot clicked Allow while using the app / Ask everytime
    if (!status.isGranted) {
      return;
    }

    PermissionStatus status_2 = await Permission.locationAlways.request();
    if (status_2.isGranted) {
      print("User clicked 'Allow location always'");
    }

    _checkInitialPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return !isLocationAlwaysGranted ? softLockScreen() : Homepage();
  }
}
