import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/features/Userprofile/Userprofilebackend.dart';

class Changepassaccountverification extends StatefulWidget {
  const Changepassaccountverification({super.key});

  @override
  State<Changepassaccountverification> createState() =>
      _ChangepassaccountverificationState();
}

class _ChangepassaccountverificationState
    extends State<Changepassaccountverification> {
  @override
  Widget build(BuildContext context) {
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Appcolors.lighterdefBGcolor,
      appBar: AppBar(
        backgroundColor: Appcolors.lighterdefBGcolor,
        leadingWidth: 200,
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SizedBox(
            width: 200,
            child: Geologicasemibold("Profile", Appcolors.black, 30, 0),
          ),
        ),
      ),
      body: Stack(
        children: [
          BackgroundContainer(phoneheight: phoneheight, phonewidth: phonewidth),
          HeadingWidget(phoneheight: phoneheight, phonewidth: phonewidth),
          bluebackbutton(phoneheight: phoneheight),
          EditingContainer(phoneheight: phoneheight, phonewidth: phonewidth),
          geoQ1(),
          Positioned(
            bottom: phoneheight * 0.17,
            left: phonewidth * 0.18,
            child: Image.asset("assets/DesPngs/2Cars.png", width: 250),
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
    );
  }
}

class BackgroundContainer extends StatelessWidget {
  final int phoneheight;
  final int phonewidth;
  const BackgroundContainer({
    required this.phoneheight,
    required this.phonewidth,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: phoneheight * 0.03,
        left: phonewidth * 0.05,
      ),
      child: Container(
        width: phonewidth.toDouble() * 0.9,
        height: phoneheight.toDouble() * 0.70,

        decoration: BoxDecoration(
          color: Appcolors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 3,
              offset: const Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
      ),
    );
  }
}

class HeadingWidget extends StatelessWidget {
  final int phoneheight;
  final int phonewidth;
  const HeadingWidget({
    required this.phoneheight,
    required this.phonewidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: phonewidth * 0.09,
        top: phoneheight * 0.04,
      ),
      child: Container(
        width: phonewidth.toDouble(),
        height: 100,
        //   color: Appcolors.defButtonColor,
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Appcolors.defBGcolor,
              ),
              child: Icon(
                Icons.person,
                size: 40,
                color: Appcolors.defButtonColor,
              ),
            ),
            SizedBox(width: 14),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Geologicasemibold("Change Password", Appcolors.black, 23, 0),
                Geologicaplain(
                  "Enter Your New Password",
                  Appcolors.black,
                  15,
                  0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class EditingContainer extends StatefulWidget {
  final int phoneheight;
  final int phonewidth;
  const EditingContainer({
    required this.phoneheight,
    required this.phonewidth,
    super.key,
  });

  @override
  State<EditingContainer> createState() => _EditingContainerState();
}

class _EditingContainerState extends State<EditingContainer> {
  @override
  Widget build(BuildContext context) {
    TextEditingController currentPasswordController = TextEditingController();
    TextEditingController newpasswordController = TextEditingController();
    return Padding(
      padding: EdgeInsets.only(
        top: widget.phoneheight * 0.18,
        left: widget.phonewidth * 0.09,
        right: widget.phonewidth * 0.05,
      ),
      child: Container(
        width: widget.phonewidth.toDouble() * 0.82,
        height: 230,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),

          color: Appcolors.defBGcolor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              boldlato("Current Password", Appcolors.defButtonColor, 16, 0),
              SizedBox(height: 4),
              SizedBox(
                width: widget.phonewidth * 0.8,
                child: TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: currentPasswordController,
                  obscureText: true,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.black,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        6.0,
                      ), // Higher number = more round
                      borderSide: BorderSide.none, // Keeps the line hidden
                    ),
                    isDense: true,
                    filled: true,
                    fillColor: Appcolors.white,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 7,
                      horizontal: 5,
                    ),
                  ),
                ),
              ),
              SizedBox(height: widget.phoneheight * 0.03),
              boldlato("New Password", Appcolors.defButtonColor, 16, 0),
              SizedBox(height: 4),
              SizedBox(
                width: widget.phonewidth * 0.8,
                child: TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: newpasswordController,
                  obscureText: true,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.black,

                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        6.0,
                      ), // Higher number = more round
                      borderSide: BorderSide.none, // Keeps the line hidden
                    ),
                    isDense: true,
                    filled: true,
                    fillColor: Appcolors.white,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 7,
                      horizontal: 5,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              SizedBox(
                height: 25,
                child: ElevatedButton(
                  onPressed: () async {
                    String? error = await changeUserPassword(
                      currentPasswordController.text,
                      newpasswordController.text,
                    );
                    if (error != null) {
                      showBeautifulSnackBar(
                        context,
                        message: error,
                        type: SnackBarType.error,
                      );
                    } else {
                      // Show success message
                      showBeautifulSnackBar(
                        context,
                        message: "Password Succefully Changed",
                        type: SnackBarType.success,
                      );
                      currentPasswordController.clear();
                      newpasswordController.clear();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.white,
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
                  child: Geologicasemibold(
                    'Change Password',
                    Appcolors.defButtonColor,
                    14,
                    .5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
