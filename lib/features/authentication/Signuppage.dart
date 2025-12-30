import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';

class Signuppage extends StatelessWidget {
  const Signuppage({super.key});

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();

    return Scaffold(
      backgroundColor: Appcolors.defBGcolor,
      body: Stack(
        children: [
          topleftbox(phonewidth, phoneheight),
          signuppanelWidgets(phonewidth, phoneheight),
          backbutton(context, phoneheight),
          geoQ(),
        ],
      ),
    );
  }
}

Widget topleftbox(int phonewidth, int phoneheight) {
  return Align(
    alignment: Alignment.topLeft,

    child: Container(
      width: phonewidth * 0.85,

      height: phoneheight * 0.18,

      decoration: BoxDecoration(
        color: Appcolors.defButtonColor,
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(50)),
      ),
      child: Padding(
        padding: EdgeInsets.all(phonewidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Latostyle("Create Account", Appcolors.white, 35, 1),
            Latostyle("Setting up Account", Appcolors.white, 17, 1),
          ],
        ),
      ),
    ),
  );
}

Widget signuppanelWidgets(int phonewidth, int phoneheight) {
  return SizedBox.expand(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
     

        Padding(
          padding:  EdgeInsets.only(bottom: phoneheight * 0.15),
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
                        Latostyle(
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
                  //! The signup panel WIDTH AND HEIGHT
                  width: phonewidth * 0.85,
                  height: phoneheight < 850 ? phoneheight * 0.60 : phoneheight * 0.50,
                  decoration: BoxDecoration(
                    color: Appcolors.white,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: SignupTextfields(),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class SignupTextfields extends StatefulWidget {
  const SignupTextfields({super.key});

  @override
  State<SignupTextfields> createState() => _SignupTextfieldsState();
}

class _SignupTextfieldsState extends State<SignupTextfields> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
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
          boldlato("First Name", Appcolors.defButtonColor, 16, 0),
          SizedBox(
            width: phonewidth * 0.5,
            child: TextField(
              controller: firstNameController,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.white,

              decoration: InputDecoration(
                isDense: true,

                contentPadding: EdgeInsets.symmetric(
                  vertical: 7,
                  horizontal: 5,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Appcolors.defTextfieldBGcolor),
                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                ),
              ),
            ),
          ),
          SizedBox(height: phoneheight * 0.01),
          boldlato("Last Name", Appcolors.defButtonColor, 16, 0),
          SizedBox(
            width: phonewidth * 0.5,
            child: TextField(
              controller: lastNameController,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.white,

              decoration: InputDecoration(
                isDense: true,

                contentPadding: EdgeInsets.symmetric(
                  vertical: 7,
                  horizontal: 5,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Appcolors.defTextfieldBGcolor),
                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                ),
              ),
            ),
          ),
          SizedBox(height: phoneheight * 0.01),
          boldlato("Email", Appcolors.defButtonColor, 16, 0),

          TextField(
            controller: emailController,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Appcolors.white,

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
            controller: passwordController,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Appcolors.white,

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
          boldlato("Confirm Password", Appcolors.defButtonColor, 16, 0),
          TextField(
            controller: confirmPasswordController,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Appcolors.white,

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
          Row(
            children: [
              SizedBox(
                width: phonewidth * 0.5,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Latostyle("Some red text I cant read", Colors.red, 14, 0),
                    SizedBox(height: phoneheight * 0.005),
                    Latostyle(
                      "Some longer text that i cant read so I put this long sentence as a replacement for it :)",
                      Appcolors.defButtonColor,
                      12.5,
                      0,
                    ),
                  ],
                ),
              ),
             
              Padding(
                padding: EdgeInsets.all(phonewidth > 400 ? phonewidth * 00.025 : phonewidth * 0.005),
                child: ElevatedButton(
                  onPressed: () {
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
