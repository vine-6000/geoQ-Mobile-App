import 'package:flutter/material.dart';

import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/features/Userprofile/Userprofilebackend.dart';

class Edituserrole extends StatefulWidget {
  const Edituserrole({super.key});

  @override
  State<Edituserrole> createState() => _EdituserroleState();
}

class _EdituserroleState extends State<Edituserrole> {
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
                Icons.directions_car,
                size: 40,
                color: Appcolors.black,
              ),
            ),
            SizedBox(width: 14),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Geologicasemibold("EDIT USER ROLE", Appcolors.black, 23, 0),
                Geologicaplain(
                  "Kindly edit your information",
                  Appcolors.black,
                  17,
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
    TextEditingController roleChangeController = TextEditingController();

    return Padding(
      padding: EdgeInsets.only(
        //space above container
        top: widget.phoneheight * 0.18,
        left: widget.phonewidth * 0.09,
        right: widget.phonewidth * 0.05,
      ),
      child: Container(
        width: widget.phonewidth.toDouble() * 0.82,
        //size of the container
        height: 160,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),

          color: Appcolors.defBGcolor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              boldlato("Role: ", Appcolors.defButtonColor, 16, 0),
              SizedBox(height: 4),
              SizedBox(
                width: widget.phonewidth * 0.8,
                child: TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: roleChangeController,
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
                    String? error = await changeUserRole(
                      roleChangeController.text,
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
                        message: "User Role updated successfully",
                        type: SnackBarType.success,
                      );
                      roleChangeController.clear();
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
                    'Update User Role',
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
