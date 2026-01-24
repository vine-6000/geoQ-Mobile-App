import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/geoqbottombar.dart';

import 'UserAuthBackEnd.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Appcolors.defBGcolor,
      body: Stack(
        children: [
          topleftbox(phonewidth: phonewidth, phoneheight: phoneheight),
          signuppanelWidgets(
            phonewidth: phonewidth,
            phoneheight: phoneheight,
            toggleLoading: toggleLoading,
          ),
          backbutton(context, phoneheight),
          geoQ1(),
          isloading ? Loadingwidget() : SizedBox.shrink(),
        ],
      ),
    );
  }

  void toggleLoading(bool value) {
    setState(() {
      isloading = value;
    });
  }
}

class topleftbox extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  const topleftbox({
    required this.phoneheight,
    required this.phonewidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,

      child: Container(
        width: phonewidth * 0.85,

        height: phoneheight * 0.18,

        decoration: BoxDecoration(
          color: Appcolors.defButtonColor,
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(50),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(phonewidth * 0.05),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Lato("Create Account", Appcolors.white, 35, 1),
              Lato("Setting up Account", Appcolors.white, 17, 1),
            ],
          ),
        ),
      ),
    );
  }
}

class signuppanelWidgets extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  final void Function(bool value) toggleLoading;
  const signuppanelWidgets({
    required this.phonewidth,
    required this.phoneheight,
    required this.toggleLoading,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: phoneheight * 0.165),
            child: SizedBox(
              width: phonewidth * 0.85,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, bottom: 4),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          boldlato(
                            "Create your account",
                            Appcolors.defButtonColor,
                            18,
                            0,
                          ),
                          Lato(
                            "Enter the following information",
                            Appcolors.defButtonColor,
                            14.5,
                            0,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: phonewidth * 0.85,
                    height: 450,
                    decoration: BoxDecoration(
                      color: Appcolors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          reverse: true,
                          padding: EdgeInsets.only(
                            bottom:
                                MediaQuery.of(context).viewInsets.bottom * 0.5,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: SignupTextfields(
                              toggleLoading: toggleLoading,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// LayoutBuilder(
//                     builder: (context, constraints) {
//                       return SingleChildScrollView(
//                         reverse: true,
//                         padding: EdgeInsets.only(//!adjust the space below the tezt fields
//                           bottom: MediaQuery.of(context).viewInsets.bottom,
//                         ),
//                         child: ConstrainedBox(
//                           constraints: BoxConstraints(
//                             minHeight: constraints.maxHeight,
//                           ),
//                           child: //!child of the container before
//                         ),
//                       );
//                     },
//                   ),

class SignupTextfields extends StatefulWidget {
  final void Function(bool value) toggleLoading;
  const SignupTextfields({required this.toggleLoading, super.key});

  @override
  State<SignupTextfields> createState() => _SignupTextfieldsState();
}

class _SignupTextfieldsState extends State<SignupTextfields> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordVisible = true;
  bool isConfirmPasswordVisible = true;
  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  boldlato("First Name", Appcolors.defButtonColor, 16, 0),
                  SizedBox(
                    width: phonewidth * 0.44,
                    child: TextField(
                      style: TextStyle(color: Appcolors.black),
                      controller: firstNameController,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,

                      decoration: InputDecoration(
                        isDense: true,

                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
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
                  SizedBox(height: phoneheight * 0.01),
                  boldlato("Last Name", Appcolors.defButtonColor, 16, 0),
                  SizedBox(
                    width: phonewidth * 0.44,
                    child: TextField(
                      style: TextStyle(color: Appcolors.black),
                      controller: lastNameController,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,

                      decoration: InputDecoration(
                        isDense: true,

                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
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
                ],
              ),
              Expanded(
                child: SizedBox(
                  height:
                      120, // Give it a fixed height so the Row knows the limits!
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: -60, // Adjust these to get your "cut off" look
                        right: -50,

                        child: Image.asset(
                          "assets/DesPngs/GuywithPhone.png",
                          width:
                              phonewidth *
                              0.5, // Slightly wider than its container
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: phoneheight * 0.01),
          boldlato("Email", Appcolors.defButtonColor, 16, 0),

          TextField(
            style: TextStyle(color: Appcolors.black),
            controller: emailController,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Appcolors.black,

            decoration: InputDecoration(
              isDense: true,

              contentPadding: EdgeInsets.symmetric(vertical: 7, horizontal: 5),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Appcolors.defTextfieldBGcolor),
                borderRadius: BorderRadius.all(Radius.circular(4.0)),
              ),
            ),
          ),
          SizedBox(height: phoneheight * 0.01),
          boldlato("Password", Appcolors.defButtonColor, 16, 0),
          TextField(
            style: TextStyle(color: Appcolors.black),
            controller: passwordController,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Appcolors.black,
            obscureText: isPasswordVisible,

            decoration: InputDecoration(
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 8.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                  child: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: Appcolors.defButtonColor,
                    size: 23,
                  ),
                ),
              ),
              suffixIconConstraints: BoxConstraints(
                minHeight: 23,
                minWidth: 23,
              ),

              isDense: true,

              contentPadding: EdgeInsets.symmetric(vertical: 7, horizontal: 5),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Appcolors.defTextfieldBGcolor),
                borderRadius: BorderRadius.all(Radius.circular(4.0)),
              ),
            ),
          ),
          SizedBox(height: phoneheight * 0.01),
          boldlato("Confirm Password", Appcolors.defButtonColor, 16, 0),
          TextField(
            style: TextStyle(color: Appcolors.black),
            controller: confirmPasswordController,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Appcolors.black,
            obscureText: isConfirmPasswordVisible,

            decoration: InputDecoration(
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 8.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isConfirmPasswordVisible = !isConfirmPasswordVisible;
                    });
                  },
                  child: Icon(
                    isConfirmPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Appcolors.defButtonColor,
                    size: 23,
                  ),
                ),
              ),
              suffixIconConstraints: BoxConstraints(
                minHeight: 23,
                minWidth: 23,
              ),

              isDense: true,

              contentPadding: EdgeInsets.symmetric(vertical: 7, horizontal: 5),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Appcolors.defTextfieldBGcolor),
                borderRadius: BorderRadius.all(Radius.circular(4.0)),
              ),
            ),
          ),
          SizedBox(height: phoneheight * 0.01),
          Row(
            children: [
              SizedBox(
                width: phonewidth * 0.5,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Lato(
                      "Terms Of Use and Privacy Policies",
                      Colors.red,
                      14,
                      0,
                    ),
                    SizedBox(height: phoneheight * 0.005),
                    Lato(
                      "By creating your account, you agree to the terms of use and privacy policies of geoQ",
                      Appcolors.defButtonColor,
                      12.5,
                      0,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.all(
                  phonewidth > 400 ? phonewidth * 00.015 : phonewidth * 0.003,
                ),
                child: ElevatedButton(
                  onPressed: () async {
                    widget.toggleLoading(true);
                    try {
                      String email = emailController.text.trim();
                      String password = passwordController.text.trim();
                      String confirmPassword = confirmPasswordController.text
                          .trim();
                      confirmPasswordController.text.trim();
                      String firstname = firstNameController.text.trim();
                      String lastname = lastNameController.text.trim();

                      //! this method is in SignupBackend.dart
                      final message = await usersignupMethod(
                        email,
                        password,
                        confirmPassword,
                        firstname,
                        lastname,
                      );
                      if (!mounted) return;
                      if (message != null) {
                        showBeautifulSnackBar(
                          context,
                          message: message,
                          type: SnackBarType.error,
                        );
                      } else {
                        Navigator.pushNamed(context, AppRoutes.emailverify);
                        showBeautifulSnackBar(
                          context,
                          message: "Account created successfully!",
                          type: SnackBarType.success,
                        );
                      }
                    } finally {
                      widget.toggleLoading(false);
                    }
                    //! will do something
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
                  child: boldlato(
                    'Create',
                    Appcolors.defTextfieldBGcolor,
                    14,
                    1.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
