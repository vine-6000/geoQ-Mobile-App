import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';

import 'package:mobile_geofencing_app/features/Userprofile/Userprofilebackend.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

//Im recieving these info from the Home page, since the Home page and this Page arent really seperate
class Userprofile extends StatefulWidget {
  final String? displayname;
  final String? email;
  final String? role;
  final String? uniqueId;
  const Userprofile({
    super.key,
    required this.displayname,
    required this.email,
    required this.role,
    required this.uniqueId,
  });

  @override
  State<Userprofile> createState() => _UserprofileState();
}

class _UserprofileState extends State<Userprofile> {
  //App permission logic
  bool isLocationAlwaysGranted = false;
  bool geofenceInitialized = false;

  bool isloading = true;
  int currentpageindex = 1;

  @override
  Widget build(BuildContext context) {
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Appcolors.lighterdefBGcolor,
        body: Stack(
          children: [
            geoQ1(),
            Column(
              children: [
                HeadingWidget(
                  username: widget.displayname!,
                  userUID: widget.uniqueId!,
                ),
                Containerwidget(
                  displayname: widget.displayname,
                  email: widget.email,
                  role: widget.role,
                  uniqueId: widget.uniqueId,
                ),
              ],
            ),
            Positioned(
              bottom: -30,
              left: -30,
              child: Image.asset(
                "assets/DesPngs/GirlWithPhone.png",
                width:
                    //    phWidth *
                    160, // Slightly wider than its container
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeadingWidget extends StatefulWidget {
  final String username;
  final String userUID;
  const HeadingWidget({
    required this.username,
    required this.userUID,
    super.key,
  });

  @override
  State<HeadingWidget> createState() => _HeadingWidgetState();
}

class _HeadingWidgetState extends State<HeadingWidget> {
  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Padding(
      padding: EdgeInsets.only(top: phoneheight * 0.04),
      child: Container(
        width: phonewidth.toDouble(),
        height: 200,
        //   color: Appcolors.white,
        child: Column(
          children: [
            SizedBox(height: 20),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Appcolors.defButtonColor,
              ),
              child: Container(
                margin: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Appcolors.white,
                ),
                child: Icon(
                  Icons.person_outlined,
                  size: 70,
                  color: Appcolors.defButtonColor,
                ),
              ),
            ),
            SizedBox(height: 10),
            Geologicasemibold(widget.username, Appcolors.black, 20, 1.5),
            Geologicasemibold(
              "UID: ${widget.userUID}",
              Appcolors.black,
              20,
              1.5,
            ),
          ],
        ),
      ),
    );
  }
}

class Containerwidget extends StatefulWidget {
  final String? displayname;
  final String? email;
  final String? role;
  final String? uniqueId;

  const Containerwidget({
    required this.displayname,
    required this.email,
    required this.role,
    required this.uniqueId,
    super.key,
  });

  @override
  State<Containerwidget> createState() => _ContainerwidgetState();
}

class _ContainerwidgetState extends State<Containerwidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.95,
        height: MediaQuery.of(context).size.height * 0.5,
        decoration: BoxDecoration(
          color: Appcolors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ProfileWidget(
                  displayname: widget.displayname,

                  uniqueId: widget.uniqueId,
                ),
                SizedBox(height: 15),
                AccountDetailsWidget(email: widget.email, role: widget.role),
                SizedBox(height: 15),
                AccountOptionsWidget(uid: widget.uniqueId ?? "No Uid"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileWidget extends StatefulWidget {
  final String? displayname;

  final String? uniqueId;

  const ProfileWidget({
    required this.displayname,

    required this.uniqueId,
    super.key,
  });

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      //  color: Appcolors.Grey_1,
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Geologicasemibold("Profile: ", Appcolors.black, 17, 1.5),
              ClearUserinfoDisplayWiddget(
                icon: Icons.person,
                heading: "Name: ",
                userinfo: widget.displayname ?? "User Name",
              ),
              SizedBox(height: 10),
              ClearUserinfoDisplayWiddget(
                icon: Icons.fingerprint_outlined,
                heading: "Unique ID: ",
                userinfo: widget.uniqueId ?? "No Unique ID",
              ),
            ],
          ),
          Column(
            children: [
              Expanded(
                child: Image.asset(
                  "assets/DesPngs/Guy.png",
                  width:
                      //    phWidth *
                      100, // Slightly wider than its container
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(
                height: 25,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.editprofile);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.defButtonColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        7,
                      ), // bigger = more rounded
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                  ),
                  child: Geologica('Edit Profile', Appcolors.white, 14, .5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AccountDetailsWidget extends StatefulWidget {
  final String? email;
  final String? role;

  const AccountDetailsWidget({
    required this.email,
    required this.role,

    super.key,
  });

  @override
  State<AccountDetailsWidget> createState() => _AccountDetailsWidgetState();
}

class _AccountDetailsWidgetState extends State<AccountDetailsWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 244,
      //    color: Appcolors.Grey_1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Geologicasemibold("Account Details: ", Appcolors.black, 17, 1.5),
          SizedBox(height: 10),
          UserinfoDisplayWiddget(
            route: AppRoutes.changeemailaccountverification,
            icon: Icons.email_outlined,
            heading: "Email: ",
            userinfo: widget.email ?? "User Name",
          ),
          SizedBox(height: 10),
          UserinfoDisplayWiddget(
            route: AppRoutes.changepassaccountverification,
            icon: Icons.lock,
            heading: "Password: ",
            userinfo: "********",
          ),
          SizedBox(height: 10),
          UserinfoDisplayWiddget(
            route: AppRoutes.editrole,
            icon: Icons.car_rental_outlined,
            heading: "Role: ",
            userinfo: widget.role ?? "No Unique ID",
          ),
        ],
      ),
    );
  }
}

class AccountOptionsWidget extends StatefulWidget {
  final String uid;
  const AccountOptionsWidget({required this.uid, super.key});

  @override
  State<AccountOptionsWidget> createState() => _AccountOptionsWidgetState();
}

class _AccountOptionsWidgetState extends State<AccountOptionsWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 82,
      //   color: Appcolors.Grey_1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Geologicasemibold("Account Options: ", Appcolors.black, 17, 1.5),
          SizedBox(height: 10),
          BottomButtons(uid: widget.uid),
        ],
      ),
    );
  }
}

//!Custom widdgets for displaying user info

class ClearUserinfoDisplayWiddget extends StatefulWidget {
  final IconData? icon;
  final String? heading;
  final String? userinfo;
  const ClearUserinfoDisplayWiddget({
    required this.icon,
    this.heading,
    this.userinfo,
    super.key,
  });

  @override
  State<ClearUserinfoDisplayWiddget> createState() =>
      _ClearUserinfoDisplayWiddgetState();
}

class _ClearUserinfoDisplayWiddgetState
    extends State<ClearUserinfoDisplayWiddget> {
  @override
  Widget build(BuildContext context) {
    double phoneWidth = MediaQuery.of(context).size.width;
    double phoneHeight = MediaQuery.of(context).size.height;
    return Container(
      width: phoneWidth * 0.6,
      height: 60,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Icon(
              widget.icon ?? Icons.question_mark,
              color: Appcolors.defButtonColor,
              size: phoneWidth * 0.10,
            ),
            const SizedBox(width: 15),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Lato(widget.heading ?? 'Unknown', Appcolors.black, 14, 1.5),
                SizedBox(height: 1),
                HammersmithOne(
                  widget.userinfo ?? 'No info available',
                  Appcolors.black,
                  17,
                  1.5,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class UserinfoDisplayWiddget extends StatefulWidget {
  final IconData? icon;
  final String? heading;
  final String? userinfo;
  final String? route;
  const UserinfoDisplayWiddget({
    required this.icon,
    required this.heading,
    required this.userinfo,
    required this.route,
    super.key,
  });

  @override
  State<UserinfoDisplayWiddget> createState() => _UserinfoDisplayWiddgetState();
}

class _UserinfoDisplayWiddgetState extends State<UserinfoDisplayWiddget> {
  @override
  Widget build(BuildContext context) {
    double phoneWidth = MediaQuery.of(context).size.width;
    double phoneHeight = MediaQuery.of(context).size.height;
    return Container(
      width: phoneWidth * 0.9,
      height: 60,
      decoration: BoxDecoration(
        color: Appcolors.defBGcolor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Icon(
              widget.icon ?? Icons.question_mark,
              color: Appcolors.defButtonColor,
            ),
            const SizedBox(width: 20),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: phoneWidth * 0.67,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Lato(
                        widget.heading ?? 'Unknown',
                        Appcolors.black,
                        13,
                        1.5,
                      ),
                      SelectableText.rich(
                        TextSpan(
                          text: 'Edit info',
                          style: GoogleFonts.lato(
                            color: Appcolors.defButtonColor,
                            decoration: TextDecoration.underline,
                            decorationThickness: 1.5,
                          ),

                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(context, widget.route!);
                            },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 3),
                HammersmithOne(
                  widget.userinfo ?? 'No info available',
                  Appcolors.black,
                  15,
                  1.5,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BottomButtons extends StatefulWidget {
  final String uid;
  const BottomButtons({required this.uid, super.key});

  @override
  State<BottomButtons> createState() => _BottomButtonsState();
}

class _BottomButtonsState extends State<BottomButtons> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: () async {
              if (!mounted) return;
              DialogService.showLogoutDialog(context, widget.uid);
              //  User? user = FirebaseAuth.instance.currentUser;
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.defButtonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  10,
                ), // bigger = more rounded
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
            ),
            child: Geologica('Log out', Appcolors.white, 14, .5),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              if (!mounted) return;
              DialogService.showDeletetDialog(context, widget.uid);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.defButtonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  10,
                ), // bigger = more rounded
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
            ),
            child: Geologica('Delete account', Appcolors.white, 14, .5),
          ),
        ],
      ),
    );
  }
}

class DialogService {
  static void showLogoutDialog(BuildContext context, String uid) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.bottomSlide,
      headerAnimationLoop: false,
      title: 'Logout',
      desc: 'Are you sure you want to log out of your account?',
      btnCancelOnPress: () {}, // Simply closes the dialog
      // Inside showLogoutDialog...
      btnOkOnPress: () async {
        String? errmessage = await removefromGeoQList(uid);
        errmessage = await signoutuser();
        if (errmessage != null) {
          if (context.mounted) {
            showBeautifulSnackBar(
              context,
              message: errmessage,
              type: SnackBarType.error,
            );
          }
        } else {
          // No Navigator call needed! The AuthGate handles it.
          if (context.mounted) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes
                  .authgate, // Point this to the route that loads Authgate()
              (route) => false,
            );
            showBeautifulSnackBar(
              context,
              message: "Successfully signed out",
              type: SnackBarType.success,
            );
          }
        }
      },
      btnOkText: 'Logout',
      btnOkColor: Colors.redAccent,
      btnCancelText: 'Cancel',
      // Customizing the header icon color for a "warning" feel
    ).show();
  }

  static void showDeletetDialog(BuildContext context, String uid) {
    final TextEditingController passwordController = TextEditingController();
    AwesomeDialog(
      context: context,
      dialogType: DialogType.error,
      animType: AnimType.bottomSlide,
      headerAnimationLoop: false,

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Confirm Deletion',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'This action is permanent. Please enter your password to confirm.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(
                  IconData(0xe47a, fontFamily: 'MaterialIcons'),
                ), // Lock icon
              ),
            ),
          ],
        ),
      ),
      customHeader: Icon(
        Icons.delete_forever,
        size: 80,
        color: Colors.red.shade700,
      ),
      btnCancelOnPress: () {}, // Simply closes the dialog
      // Inside showDeletetDialog...
      btnOkOnPress: () async {
        // 1. Capture the context immediately before the async gap
        final navigator = Navigator.of(context);

        String? errmessag = await removefromGeoQList(uid);
        errmessag = await deleteUserAccount(passwordController.text);

        if (errmessag != null) {
          if (context.mounted) {
            showBeautifulSnackBar(
              context,
              message: errmessag,
              type: SnackBarType.error,
            );
          }
        } else {
          // 2. Clear the stack and go to AuthGate immediately
          // Don't wait for the stream—force the app to restart logic.
          navigator.pushNamedAndRemoveUntil(
            AppRoutes.authgate,
            (route) => false,
          );

          // 3. Show the snackbar on the NEW screen (the Opening page)
          // We use rootContext or a slight delay if needed, but the forced
          // navigation above is what solves your "stuck" problem.
          print("User deleted and stack cleared.");
        }
      },
      btnOkText: 'Delete',
      btnOkColor: Colors.red,
      btnCancelText: 'Cancel',
      btnCancelColor: Colors.redAccent,
      // Customizing the header icon color for a "warning" feel
    ).show();
  }
}
