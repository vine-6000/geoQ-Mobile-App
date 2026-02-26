import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';

import 'package:mobile_geofencing_app/core/widgets/Applogo.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'UserAuthBackEnd.dart';
import 'dart:async';

class Verrifyingemail extends StatefulWidget {
  const Verrifyingemail({super.key});

  @override
  State<Verrifyingemail> createState() => _VerrifyingemailState();
}

class _VerrifyingemailState extends State<Verrifyingemail> {
  @override
  void initState() {
    sendemailimidietly();
    startTimer();
    super.initState();
  }

  Future<void> sendemailimidietly() async {
    String? err = await Sendemailverification();
    if (!mounted) return;
    if (err != null) {
      showBeautifulSnackBar(context, message: err, type: SnackBarType.error);
    } else {
      showBeautifulSnackBar(
        context,
        message: "Email verification has been sent",
        type: SnackBarType.success,
      );
    }
  }

  Timer? _timer;
  int secondsLeft = 0;

  void startTimer() {
    _timer?.cancel(); // stop any existing timer

    setState(() {
      secondsLeft = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsLeft == 0) {
        timer.cancel();
      } else {
        setState(() {
          // print(secondsLeft);
          secondsLeft--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();

    super.dispose();
  }

  bool isloading = false;

  void changeisloading() {
    setState(() {
      isloading = !isloading;
    });
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        backgroundColor: Appcolors.defBGcolor,
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: phoneheight * 0.065),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  "assets/DesPngs/3guysatcar.png",
                  width: phonewidth * 0.6,
                ),
              ),
            ),
            topBanner(phWidth: phonewidth, phHeight: phoneheight),
            widgetsincenter(
              onToggleLoading: changeisloading,
              phWidth: phonewidth,
              phHeight: phoneheight,
              secondleft: secondsLeft,
              startthetimer: startTimer,
            ),

            geoQ1(),
            backbutton(context, phoneheight),
            if (isloading) const Loadingwidget(),
          ],
        ),
      ),
    );
  }
}

class widgetsincenter extends StatelessWidget {
  final int phWidth;
  final int phHeight;
  final int secondleft;
  final VoidCallback startthetimer;
  final VoidCallback onToggleLoading;
  const widgetsincenter({
    required this.phWidth,
    required this.phHeight,
    required this.secondleft,
    required this.startthetimer,
    required this.onToggleLoading,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    return SizedBox.expand(
      child: Padding(
        padding: EdgeInsets.only(bottom: phHeight * 0.2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: phWidth * 0.27,
              backgroundColor: Appcolors.white,
              child: Center(
                child: Text("✉", style: TextStyle(fontSize: phWidth * 0.35)),
              ),
            ),
            SizedBox(height: 10),
            boldlato("Account Verification", Appcolors.black, 25, 0.1),
            SizedBox(height: 5),
            Lato("A verification link has been sent", Appcolors.black, 16, 0.1),
            Lato("to ${user!.email}", Appcolors.black, 16, 0.1),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lato("Please check your email's ", Appcolors.black, 13, 0.1),
                boldlato("SPAM", Appcolors.black, 13, 0.1),
                Lato(" inbox", Appcolors.black, 13, 0.1),
              ],
            ),
            SizedBox(height: phHeight * 0.03),
            Buttons(
              secondsleft: secondleft,
              startthetimer: startthetimer,
              onToggleLoading: onToggleLoading,
            ),
            (secondleft > 0)
                ? Lato(
                    "Please wait before resending: $secondleft",
                    Appcolors.black,
                    13,
                    0.1,
                  )
                : Lato("", Appcolors.black, 13, 0.1),
          ],
        ),
      ),
    );
  }
}

class Buttons extends StatefulWidget {
  final VoidCallback onToggleLoading;
  const Buttons({
    required this.secondsleft,
    required this.startthetimer,
    required this.onToggleLoading,
    super.key,
  });
  final int secondsleft;
  final VoidCallback startthetimer;
  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    int phWidth = MediaQuery.of(context).size.width.toInt();

    return Column(
      children: [
        SizedBox(
          child: SizedBox(
            width: phWidth * 0.65,
            height: phWidth * 0.075,
            child: ElevatedButton(
              onPressed: () async {
                try {
                  widget.onToggleLoading();
                  User? user = FirebaseAuth.instance.currentUser;
                  if (user == null) {
                    widget.onToggleLoading(); // Must turn off before returning!
                    return;
                  }
                  await user.reload();
                  user = FirebaseAuth.instance.currentUser;
                  if (user == null) {
                    widget.onToggleLoading(); // Must turn off before returning!
                    return;
                  }

                  if (!mounted) return;
                  if (user.emailVerified) {
                    showBeautifulSnackBar(
                      context,
                      message: "Email has been verified",
                      type: SnackBarType.success,
                    );
                    widget.onToggleLoading();
                    Navigator.pushNamed(context, AppRoutes.emailverified);
                  } else {
                    showBeautifulSnackBar(
                      context,
                      message: "Your email is still not verified",
                      type: SnackBarType.error,
                    );
                  }
                } catch (e) {
                  showBeautifulSnackBar(
                    context,
                    message: "An error occurred",
                    type: SnackBarType.error,
                  );
                } finally {
                  widget.onToggleLoading();
                }
              },

              //Border.all(width: 0),
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    10,
                  ), // bigger = more rounded
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 0,
                  vertical: 4.5,
                ),
              ),

              child: boldlato(
                "I have verified my Account",
                Appcolors.black,
                14,
                0.1,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          child: SizedBox(
            width: phWidth * 0.65,
            height: phWidth * 0.075,
            child: ElevatedButton(
              onPressed: (widget.secondsleft > 0)
                  ? null
                  : () async {
                      try {
                        widget.onToggleLoading();
                        final String? errmessage =
                            await Sendemailverification();
                        if (!mounted) return;
                        if (errmessage == null) {
                          widget.startthetimer();
                          showBeautifulSnackBar(
                            context,
                            message: "Email verification has been Re-Sent!",
                            type: SnackBarType.success,
                          );
                        } else if (errmessage ==
                            "Your email is already verified.") {
                          showBeautifulSnackBar(
                            context,
                            message: errmessage,
                            type: SnackBarType.info,
                          );
                        } else {
                          showBeautifulSnackBar(
                            context,
                            message: errmessage,
                            type: SnackBarType.error,
                          );
                        }
                      } catch (e) {
                        showBeautifulSnackBar(
                          context,
                          message: "An Error Has Occured",
                          type: SnackBarType.error,
                        );
                      } finally {
                        if (mounted) {
                          widget.onToggleLoading();
                        }
                      }
                    },

              //Border.all(width: 0),
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    10,
                  ), // bigger = more rounded
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 0,
                  vertical: 4.5,
                ),
              ),

              child: boldlato(
                "Resend Email Verification",
                Appcolors.black,
                14,
                0.1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class topBanner extends StatelessWidget {
  final int phWidth;
  final int phHeight;
  const topBanner({required this.phWidth, required this.phHeight, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: phWidth.toDouble(),
      height: phHeight * 0.22,

      decoration: BoxDecoration(
        color: Appcolors.defButtonColor,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
      ),

      child: Stack(
        children: [
          Positioned(
            right: 0,
            bottom: 0,
            child: Image.asset(
              "assets/DesPngs/2girls.png",
              width: phWidth * 0.6,
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                phHeight * 0.03,
                phHeight * 0.06,
                0,
                0,
              ),
              child: NEWandImprovedApplogo(
                width: 125,
                color: Appcolors.white,
                deccolor: Appcolors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
