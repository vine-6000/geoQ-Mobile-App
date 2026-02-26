import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/Applogo.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';
import 'UserAuthBackEnd.dart';

import 'dart:async';

class Forgotpasswordpage extends StatefulWidget {
  const Forgotpasswordpage({super.key});

  @override
  State<Forgotpasswordpage> createState() => _Forgotpasswordpage();
}

class _Forgotpasswordpage extends State<Forgotpasswordpage> {
  Timer? _timer;
  int secondsLeft = 0;

  void startTimer() {
    _timer?.cancel(); // stop any existing timer

    setState(() {
      secondsLeft = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsLeft == 0) {
        timer.cancel(); // Stop the timer when it hits 0
        setState(() {}); // One last rebuild to enable the button
      } else {
        setState(() {
          secondsLeft--; // Keep counting down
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
        resizeToAvoidBottomInset: false,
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

            widgetsincenter(
              onToggleLoading: changeisloading,
              phWidth: phonewidth,
              phHeight: phoneheight,
              secondleft: secondsLeft,
              startthetimer: startTimer,

              // 2. PASS THESE DOWN
            ),

            geoQ1(),
            backbutton(context, phoneheight),
            topBanner(phWidth: phonewidth, phHeight: phoneheight),
            if (isloading) const Loadingwidget(),
          ],
        ),
      ),
    );
  }
}

class widgetsincenter extends StatefulWidget {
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
  State<widgetsincenter> createState() => _widgetsincenterState();
}

class _widgetsincenterState extends State<widgetsincenter> {
  bool hasbeenclicked = false;
  TextEditingController emailcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Padding(
        padding: EdgeInsets.only(bottom: widget.phHeight * 0.2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                "assets/DesPngs/padlock.png",
                width: widget.phWidth * 0.5,
              ),
            ),
            SizedBox(height: 10),
            boldlato("Reset Password Page", Appcolors.black, 25, 0.1),
            SizedBox(height: 5),

            if (hasbeenclicked)
              Lato(
                "A Reset Password link has been sent",
                Appcolors.black,
                16,
                0.1,
              )
            else
              Lato("Please enter your Email", Appcolors.black, 16, 0.1),
            SizedBox(height: 10),
            if (hasbeenclicked)
              Lato(
                "to ${emailcontroller.text.trim()}",
                Appcolors.black,
                16,
                0.1,
              )
            else
              SizedBox(
                width: widget.phWidth * 0.8,
                child: TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: emailcontroller,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.defBGcolor,

                  decoration: InputDecoration(
                    hintText: "Enter Email",
                    hintStyle: TextStyle(color: Appcolors.Grey_2),
                    filled: true,
                    fillColor: Color.fromARGB(255, 242, 255, 252),
                    isDense: true,

                    contentPadding: EdgeInsets.symmetric(
                      vertical: 11,
                      horizontal: 5,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Appcolors.defTextfieldBGcolor,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ),
                ),
              ),

            SizedBox(height: 15),
            if (hasbeenclicked)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Lato("Please check your email's ", Appcolors.black, 13, 0.1),
                  boldlato("SPAM", Appcolors.black, 13, 0.1),
                  Lato(" inbox", Appcolors.black, 13, 0.1),
                ],
              )
            else
              SizedBox.shrink(),
            SizedBox(height: widget.phHeight * 0.03),
            SizedBox(
              child: SizedBox(
                width: widget.phWidth * 0.65,
                height: widget.phWidth * 0.075,
                child: ElevatedButton(
                  onPressed: (widget.secondleft > 0)
                      ? null
                      : () async {
                          try {
                            widget.onToggleLoading();

                            String? err = await resetPassword(
                              emailcontroller.text.trim(),
                            );
                            if (!mounted) return; // Critical safety check
                            if (err != null) {
                              showBeautifulSnackBar(
                                context,
                                message: err,
                                type: SnackBarType.error,
                              );
                            } else {
                              setState(() {
                                hasbeenclicked = true;
                                widget.startthetimer();
                              });

                              showBeautifulSnackBar(
                                context,
                                message:
                                    "Reset Password Email Sent Successfully!",
                                type: SnackBarType.success,
                              );
                            }
                          } catch (e) {
                            showBeautifulSnackBar(
                              context,
                              message: "An error has occured",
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

                  child: (hasbeenclicked)
                      ? boldlato(
                          "Resend Password Reset Email",
                          Appcolors.black,
                          14,
                          0.1,
                        )
                      : boldlato(
                          "Send Password Reset Email",
                          Appcolors.black,
                          14,
                          0.1,
                        ),
                ),
              ),
            ),
            (widget.secondleft > 0)
                ? Lato(
                    "Please wait before resending: ${widget.secondleft}",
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
