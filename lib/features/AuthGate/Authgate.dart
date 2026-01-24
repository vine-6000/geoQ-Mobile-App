import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/features/AuthGate/Opeenningpage.dart';
import 'dart:io';

import '../../core/Decoration/Colors.dart';

import 'NeedtoUpdate.dart';
import 'CheckAppVer.dart';
import 'SignedinUser.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'Nointernetconnection.dart';

final String currentAppVersion = "0.5.5";

class Authgate extends StatefulWidget {
  const Authgate({super.key});

  @override
  State<Authgate> createState() => _AuthgateState();
}

class _AuthgateState extends State<Authgate> {
  String requiredVersion = "Unknown";
  bool isLoading = true;
  bool hasInternet = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      startupchecks();
    });
  }

  Future<bool> hasActualInternet() async {
    try {
      // Connect to Google DNS (8.8.8.8) on port 53 (DNS port)
      // This is usually much faster than lookup
      final socket = await Socket.connect(
        '8.8.8.8',
        53,
        timeout: const Duration(seconds: 3),
      );

      socket.destroy(); // Close the connection immediately
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> startupchecks() async {
    setState(() => isLoading = true);

    hasInternet = await hasActualInternet();
    if (!hasInternet) {
      setState(() => isLoading = false);
      return;
    }

    String? returnedval = await checkAppVersion();

    if (!mounted) return;

    if (returnedval != null) {
      requiredVersion = returnedval;
    }

    // Finish loading after all checks are done
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Appcolors.defBGcolor,
        body: Loadingwidget(),
      );
    }
    if (!hasInternet) {
      return NoInternetPage(checkWifandVer: startupchecks);
    }
    if (currentAppVersion != requiredVersion) {
      return UpdateRequiredPage(
        currentVersion: currentAppVersion,
        requiredVersion: requiredVersion,
      );
    }
    final user = FirebaseAuth.instance.currentUser;

    if (user == null || !user.emailVerified) {
      return Oppenningpage();
    }
    return Signedinpage();
  }
}
