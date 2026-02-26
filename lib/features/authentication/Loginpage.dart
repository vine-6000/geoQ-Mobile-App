import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';

import 'UserAuthBackEnd.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool isSeen = false;
  bool isloading = false;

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
            Positioned(
              bottom: 50,
              left: phonewidth / 4,
              width: phonewidth * 0.5,
              child: Image.asset("assets/DesPngs/Cargovroom.png"),
            ),

            Positioned(
              top: 5,
              left: -20,
              width: phonewidth * 0.5,
              child: Image.asset("assets/DesPngs/2people.png"),
            ),

            LoginPanel(context, setState, isSeen, isloading, toggleLoading),
            backbutton(context, phoneheight),
            geoQ1(),
            isloading ? Loadingwidget() : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  void toggleLoading(bool value) {
    setState(() {
      isloading = value;
    });
  }
}

Widget LoginPanel(
  BuildContext context,
  void Function(VoidCallback fn)? setState,
  bool isSeen,
  bool isloading,
  void Function(bool value) toggleLoading,
) {
  int phonewidth = MediaQuery.of(context).size.width.toInt();
  int phoneheight = MediaQuery.of(context).size.height.toInt();
  return SizedBox.expand(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(
            bottom: phoneheight < 800 ? phoneheight * 0.15 : phoneheight * 0.15,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: 400, maxHeight: 520),
            child: Container(
              width: phonewidth * 0.85,
              height: phoneheight < 850
                  ? phoneheight * 0.80
                  : phoneheight * 0.60,
              decoration: BoxDecoration(
                color: Appcolors.defButtonColor,
                borderRadius: BorderRadius.all(Radius.circular(50)),
                border: Border.all(
                  color: Appcolors.black, // pick your color
                  width: 1, // pick your thickness
                ),
              ),

              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    reverse: true,
                    padding: EdgeInsets.only(
                      //!adjust the space below the tezt fields
                      bottom: MediaQuery.of(context).viewInsets.bottom * 0.5,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: LoginpanelWidgets(toggleLoading: toggleLoading),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// callback to toggle loading

class LoginpanelWidgets extends StatefulWidget {
  final void Function(bool value) toggleLoading;

  const LoginpanelWidgets({required this.toggleLoading, super.key});

  @override
  State<LoginpanelWidgets> createState() => _LoginpanelWidgetsState();
}

class _LoginpanelWidgetsState extends State<LoginpanelWidgets> {
  bool cnabeseen = true;

  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    return Padding(
      padding: const EdgeInsets.fromLTRB(30.0, 15.0, 30.0, 10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // boldlato("Welcome Back!", Appcolors.white, 24, 0.1)
          Text(
            "Welcome back!",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 34,
              color: Appcolors.white,
            ),
          ),
          SizedBox(height: phonewidth * 0.0001),
          Text(
            "Log into your account",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Appcolors.white,
            ),
          ),
          SizedBox(height: phonewidth * 0.05),
          CircleAvatar(
            radius: 50,
            backgroundColor: Appcolors.white,
            child: Icon(
              Icons.person_outline,
              size: phonewidth * 0.175,
              color: Appcolors.defButtonColor,
            ),
          ),
          SizedBox(height: phonewidth * 0.02),

          Align(
            alignment: Alignment.centerLeft,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Poppinstyle("Email:", Appcolors.white, 14, 0),
                SizedBox(height: phonewidth * 0.01),

                TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: emailcontroller,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.defBGcolor,

                  decoration: InputDecoration(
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

                SizedBox(height: phonewidth * 0.03),

                Poppinstyle("Password:", Appcolors.white, 14, 0),
                SizedBox(height: phonewidth * 0.01),
                TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: passwordcontroller,
                  obscureText: cnabeseen,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.defBGcolor,

                  decoration: InputDecoration(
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
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          cnabeseen = !cnabeseen;
                        });
                      },
                      icon: Icon(
                        cnabeseen ? Icons.visibility : Icons.visibility_off,
                        color: Appcolors.defButtonColor,
                        size: phonewidth * 0.06,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: phonewidth * 0.05),
                Center(
                  child: ElevatedButton(
                    onPressed: () async {
                      widget.toggleLoading(true);
                      try {
                        String email = emailcontroller.text.trim();
                        String password = passwordcontroller.text.trim();
                        String? message = await userloginMethod(
                          email,
                          password,
                        );
                        if (message != null) {
                          showBeautifulSnackBar(
                            context,
                            message: message,
                            type: SnackBarType.error,
                          );
                          if (message ==
                              "Account exists but is not verified! Redirecting to verification page") {
                            wantToVerify(context);
                          }
                        } else {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.hpAndLocGate,
                            (route) => false, // Remove ALL previous routes
                          );
                          showBeautifulSnackBar(
                            context,
                            message: "Log in succesful!",
                            type: SnackBarType.success,
                          );
                        }
                      } finally {
                        widget.toggleLoading(false);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 242, 255, 252),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          30,
                        ), // bigger = more rounded
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 4.5,
                      ),
                    ),
                    child: boldlato(
                      'L O G I N',
                      Appcolors.defButtonColor,
                      16,
                      1.5,
                    ),
                  ),
                ),
                SizedBox(height: phonewidth * 0.03),
                Center(
                  child: SelectableText.rich(
                    TextSpan(
                      text: 'Dont have an account? ',
                      style: TextStyle(
                        color: Appcolors.defTextfieldBGcolor,
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(
                          text: 'Create account!',
                          style: TextStyle(
                            color: Colors.white,
                            decoration: TextDecoration.underline,
                            decorationColor: Appcolors.defTextfieldBGcolor,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(context, AppRoutes.signup);
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Center(
                  child: SelectableText.rich(
                    TextSpan(
                      text: 'Forgot Password? ',
                      style: TextStyle(
                        color: Appcolors.defTextfieldBGcolor,
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(
                          text: 'Reset Here!',
                          style: TextStyle(
                            color: Colors.white,
                            decoration: TextDecoration.underline,
                            decorationColor: Appcolors.defTextfieldBGcolor,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.resetpassword,
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

wantToVerify(BuildContext context) {
  return AwesomeDialog(
    context: context,
    dialogType: DialogType.noHeader, // Remove icon
    animType: AnimType.bottomSlide,

    // Title
    title: 'Email NOT Verified!',
    titleTextStyle: GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),

    // Description
    desc:
        'Your Email account appears to be not verified, would you like to verify it?',
    descTextStyle: GoogleFonts.poppins(
      fontSize: 16,
      color: Colors.grey[700],
      fontWeight: FontWeight.w500,
    ),

    // Buttons
    btnOkText: 'Continue',
    btnOkColor: Appcolors.defButtonColor,
    btnOkOnPress: () {
      Navigator.pushNamed(context, AppRoutes.emailverify);
    },

    // Optional cancel button
    btnCancelText: 'Not now',
    btnCancelOnPress: () {},

    // Styling
    dialogBackgroundColor: Colors.white,
    padding: EdgeInsets.all(20),
    borderSide: BorderSide(color: Appcolors.defButtonColor, width: 2),
    width: MediaQuery.of(context).size.width * 0.99,
  ).show();
}
