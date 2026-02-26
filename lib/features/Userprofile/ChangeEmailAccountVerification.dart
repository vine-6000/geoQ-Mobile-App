import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/features/Userprofile/Userprofilebackend.dart';

class Changeemailaccountverification extends StatefulWidget {
  const Changeemailaccountverification({super.key});

  @override
  State<Changeemailaccountverification> createState() =>
      _ChangeemailaccountverificationState();
}

class _ChangeemailaccountverificationState
    extends State<Changeemailaccountverification> {
  bool isloading = false;

  void changeisloading() {
    setState(() {
      isloading = !isloading;
    });
  }

  @override
  Widget build(BuildContext context) {
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    final mediaQueryData = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Appcolors.lighterdefBGcolor,

        body: Stack(
          children: [
            Positioned(
              left: 20,
              top: 20,
              child: Geologicasemibold("Profile", Appcolors.black, 30, 0),
            ),
            BackgroundContainer(
              onToggleLoading: changeisloading,
              phoneheight: phoneheight,
              phonewidth: phonewidth,
            ),

            bluebackbutton(phoneheight: phoneheight),

            geoQ1(),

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
            if (isloading) const Loadingwidget(),
          ],
        ),
      ),
    );
  }
}

class BackgroundContainer extends StatelessWidget {
  final int phoneheight;
  final int phonewidth;
  final VoidCallback onToggleLoading;
  const BackgroundContainer({
    required this.phoneheight,
    required this.phonewidth,
    required this.onToggleLoading,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: phoneheight * 0.1, left: phonewidth * 0.05),
      child: Container(
        width: phonewidth.toDouble() * 0.9,
        height: 530,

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
        child: Stack(
          children: [
            Positioned(
              bottom: 20,
              left: phonewidth * 0.15,
              child: Image.asset("assets/DesPngs/2Cars.png", width: 250),
            ),
            Column(
              children: [
                HeadingWidget(phoneheight: phoneheight, phonewidth: phonewidth),
                EditingContainer(
                  onToggleLoading: onToggleLoading,
                  phoneheight: phoneheight,
                  phonewidth: phonewidth,
                ),
              ],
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
        left: phonewidth * 0.05,
        top: phoneheight * 0.01,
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
                Geologicasemibold("Change Email", Appcolors.black, 23, 0),
                Geologicaplain("Account Verification", Appcolors.black, 15, 0),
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
  final VoidCallback onToggleLoading;
  const EditingContainer({
    required this.phoneheight,
    required this.phonewidth,
    required this.onToggleLoading,
    super.key,
  });

  @override
  State<EditingContainer> createState() => _EditingContainerState();
}

class _EditingContainerState extends State<EditingContainer> {
  TextEditingController currentPassword = TextEditingController();
  TextEditingController newEmailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.phonewidth.toDouble() * 0.82,
      height: 230,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),

        color: Appcolors.defBGcolor,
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
              boldlato("Current Password: ", Appcolors.defButtonColor, 16, 0),
              SizedBox(height: 4),
              SizedBox(
                width: widget.phonewidth * 0.8,
                child: TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: currentPassword,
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
              boldlato("New Email Address: ", Appcolors.defButtonColor, 16, 0),
              SizedBox(height: 4),
              SizedBox(
                width: widget.phonewidth * 0.8,
                child: TextField(
                  style: TextStyle(color: Appcolors.black),
                  controller: newEmailController,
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
                    widget.onToggleLoading();
                    String? error = await changeUserEmail(
                      currentPassword.text,
                      newEmailController.text,
                    );
                    if (error != null) {
                      showBeautifulSnackBar(
                        context,
                        message: error,
                        type: SnackBarType.error,
                      );
                    } else {
                      showBeautifulSnackBar(
                        context,
                        message: "Change Email has been Sent!",
                        type: SnackBarType.success,
                      );
                      Navigator.pushNamed(
                        context,
                        AppRoutes
                            .changeEamilVeirfy, // Make sure this matches your route name
                        arguments: {
                          'newEmail': newEmailController.text,
                          'currentPassword': currentPassword.text,
                        },
                      );
                    }
                    widget.onToggleLoading();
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
                    'Change Email',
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
