import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/database/database_dervice.dart';
import 'package:mobile_geofencing_app/features/Userprofile/Userprofilebackend.dart';

class Userprofile extends StatefulWidget {
  const Userprofile({super.key});

  @override
  State<Userprofile> createState() => _UserprofileState();
}

class _UserprofileState extends State<Userprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lighterdefBGcolor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                //  User? user = FirebaseAuth.instance.currentUser;
                String? errmessage = await signoutuser();
                if (errmessage != null) {
                  if (!mounted) return;

                  showBeautifulSnackBar(
                    context,
                    message: errmessage,
                    type: SnackBarType.error,
                  );
                } else {
                  showBeautifulSnackBar(
                    context,
                    message: "Sucessfully signedout User",
                    type: SnackBarType.error,
                  );
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.oppening,
                    (Route<dynamic> route) =>
                        false, // This "false" clears the entire history
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.defButtonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    30,
                  ), // bigger = more rounded
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 3,
                ),
              ),
              child: Geologica('Log out button', Appcolors.white, 14, .5),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                String? errmessag = await deleteuseracccount();

                if (errmessag != null) {
                  if (!mounted) return;
                  showBeautifulSnackBar(
                    context,
                    message: errmessag,
                    type: SnackBarType.error,
                  );
                } else {
                  if (!mounted) return;
                  showBeautifulSnackBar(
                    context,
                    message: "User data has been deleted",
                    type: SnackBarType.error,
                  );
                  if (!mounted) return;
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.oppening,
                    (Route<dynamic> route) =>
                        false, // This "false" clears the entire history
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.defButtonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    30,
                  ), // bigger = more rounded
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 3,
                ),
              ),
              child: Geologica(
                'Delete account button',
                Appcolors.white,
                14,
                .5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
