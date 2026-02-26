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

final String currentAppVersion = "1.2.5";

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
    // 1. Permanent Loading State (While checking Internet/Version)
    if (isLoading) {
      return Scaffold(
        backgroundColor: Appcolors.defBGcolor,
        body: const Loadingwidget(),
      );
    }

    // 2. The Internet Guard
    if (!hasInternet) {
      return NoInternetPage(checkWifandVer: startupchecks);
    }

    // 3. THE VERSION LOCK (Strict Check)
    // This will stay on the Update page until the versions match exactly.
    if (currentAppVersion != requiredVersion) {
      return UpdateRequiredPage(
        currentVersion: currentAppVersion,
        requiredVersion: requiredVersion,
      );
    }

    // 4. THE AUTH GUARD (Reactive)
    // By using a Stream, the UI "listens" for the account deletion.
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: Appcolors.defBGcolor,
            body: const Loadingwidget(),
          );
        }

        final user = snapshot.data;

        // If user is deleted or logs out, snapshot.data becomes null.
        // This builder will immediately swap Signedinpage() for Oppenningpage().
        if (user == null || !user.emailVerified) {
          return const Oppenningpage();
        }

        return const Signedinpage();
      },
    );
  }
}
