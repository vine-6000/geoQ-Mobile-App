import 'package:flutter/material.dart';

import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/HelloWelcomebanner.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';

import 'addCarBackend.dart';

class Addcarui extends StatefulWidget {
  const Addcarui({super.key});

  @override
  State<Addcarui> createState() => _AddcaruiState();
}

class _AddcaruiState extends State<Addcarui> {
  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          helloWelcomebanner2(phonewidth, phoneheight),
          filloutpanel(phonewidth, phoneheight, toggleLoading),
          geoQ2(phonewidth, phoneheight),
          backbutton(context, phoneheight),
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

Widget filloutpanel(
  int phonewidth,
  int phoneheight,
  void Function(bool value) toggleLoading,
) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Geologica("Fill out necessary", Appcolors.black, 22, 0),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Geologica("information", Appcolors.black, 22, 0),
      ),

      Container(
        width: phonewidth * 0.87,
        height: 440,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          color: Appcolors.lighterdefBGcolor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: TextfieldsandTexts(toggleLoading: toggleLoading),
        ),
      ),
    ],
  );
}

class TextfieldsandTexts extends StatefulWidget {
  final void Function(bool value) toggleLoading;
  const TextfieldsandTexts({required this.toggleLoading, super.key});

  @override
  State<TextfieldsandTexts> createState() => _TextfieldsandTextsState();
}

class _TextfieldsandTextsState extends State<TextfieldsandTexts> {
  TextEditingController vehicleTypecontroller = TextEditingController();
  TextEditingController vehicleColorcontroller = TextEditingController();
  TextEditingController vehicleBrandcontroller = TextEditingController();
  TextEditingController vehicleModelcontroller = TextEditingController();
  TextEditingController vehiclePlatenumbercontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          HammersmithOne("VEHICLE INFORMATION", Appcolors.black, 22, 0),

          Geologica(
            "to be filled out by parent or driver",
            Appcolors.black,
            14,
            0,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HammersmithOne("Vehicle Type", Appcolors.black, 16, 0),
                  SizedBox(
                    height: 35,
                    width: 130,
                    child: TextField(
                      controller: vehicleTypecontroller,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,

                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: Appcolors.white,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 5,
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HammersmithOne("Vehicle Color", Appcolors.black, 16, 0),
                  SizedBox(
                    height: 35,
                    width: 130,
                    child: TextField(
                      controller: vehicleColorcontroller,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,

                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: Appcolors.white,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 5,
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 10),
          HammersmithOne("Vehicle Brand", Appcolors.black, 16, 0),
          SizedBox(
            height: 35,
            width: 200,
            child: TextField(
              controller: vehicleBrandcontroller,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.black,

              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Appcolors.white,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 7,
                  horizontal: 5,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          HammersmithOne("Vehicle Model", Appcolors.black, 16, 0),
          SizedBox(
            height: 35,
            width: 200,
            child: TextField(
              controller: vehicleModelcontroller,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.black,

              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Appcolors.white,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 7,
                  horizontal: 5,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(Radius.circular(4.0)),
                ),
              ),
            ),
          ),
          SizedBox(height: 15),
          Container(
            width: 250,
            height: 75,
            decoration: BoxDecoration(
              color: Appcolors.defButtonColor,
              borderRadius: BorderRadius.all(Radius.circular(7)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10.0, 4, 10, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Lato("PLATE NUMBER ", Appcolors.white, 17, 0),

                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    width: 200,
                    child: TextField(
                      controller: vehiclePlatenumbercontroller,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,

                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: Appcolors.white,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 0,
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              widget.toggleLoading(true);
              String vehicleType = vehicleTypecontroller.text.trim();
              String vehicleColor = vehicleColorcontroller.text.trim();
              String vehicleBrand = vehicleBrandcontroller.text.trim();
              String vehicleModel = vehicleModelcontroller.text.trim();
              String vehiclePlatenumber = vehiclePlatenumbercontroller.text
                  .trim();

              String? errmessage = await addCarInfo(
                vehicleType,
                vehicleColor,
                vehicleBrand,
                vehicleModel,
                vehiclePlatenumber,
              );
              if (errmessage != null) {
                showBeautifulSnackBar(
                  context,
                  message: errmessage,
                  type: SnackBarType.error,
                );
              } else {
                showBeautifulSnackBar(
                  context,
                  message: "Car successfuly added to database!",
                  type: SnackBarType.success,
                );
                vehicleTypecontroller.clear();
                vehicleColorcontroller.clear();
                vehicleBrandcontroller.clear();
                vehicleModelcontroller.clear();
                vehiclePlatenumbercontroller.clear();
              }
              widget.toggleLoading(false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.defButtonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  30,
                ), // bigger = more rounded
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
            ),
            child: boldlato('Save', Appcolors.white, 14, 1.5),
          ),
        ],
      ),
    );
  }
}
