import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/HelloWelcomebanner.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';

import 'CarBackend.dart';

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
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            bottom: phoneheight * 0.14,
            child: filloutpanel(
              phonewidth: phonewidth,
              phoneheight: phoneheight,
              toggleLoading: toggleLoading,
            ),
          ),
          VehicleBanner(phonewidth: phonewidth, phoneheight: phoneheight),
          geoQ2_withbutton(
            phonewidth: phonewidth,
            phoneheight: phoneheight,
            context: context,
          ),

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

class filloutpanel extends StatelessWidget {
  final void Function(bool value) toggleLoading;
  final int phonewidth;
  final int phoneheight;
  const filloutpanel({
    required this.toggleLoading,
    required this.phoneheight,
    required this.phonewidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: phonewidth * 0.87,
      height: 540,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        color: Appcolors.defButtonColor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.only(
                //!adjust the space below the tezt fields
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: TextfieldsandTexts(toggleLoading: toggleLoading),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TextfieldsandTexts extends StatefulWidget {
  final void Function(bool value) toggleLoading;
  const TextfieldsandTexts({required this.toggleLoading, super.key});

  @override
  State<TextfieldsandTexts> createState() => _TextfieldsandTextsState();
}

class _TextfieldsandTextsState extends State<TextfieldsandTexts> {
  String selectedvehicleColor = "none";

  void getvehiclecolor(String vehiclecarcolor) {
    setState(() {
      selectedvehicleColor = vehiclecarcolor;
      debugPrint("selectedvehicleColor: $selectedvehicleColor");
    });
  }

  TextEditingController vehicleTypecontroller = TextEditingController();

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
          HammersmithOne("ADD VEHICLE INFORMATION", Appcolors.white, 22, 0),

          Geologica(
            "to be filled out by parent or driver",
            Appcolors.white,
            14,
            0,
          ),
          SizedBox(height: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HammersmithOne("Vehicle Type", Appcolors.white, 16, 0),
              SizedBox(
                height: 35,
                width: 200,
                child: TextField(
                  controller: vehicleTypecontroller,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.black,
                  style: TextStyle(
                    color: Colors
                        .black, // This changes the user's input text color
                  ),
                  decoration: InputDecoration(
                    hintText: "Motor, Car, etc ",
                    hintStyle: TextStyle(color: Appcolors.Grey_2),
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

          SizedBox(height: 10),
          HammersmithOne("Vehicle Brand", Appcolors.white, 16, 0),
          SizedBox(
            height: 35,
            width: 200,
            child: TextField(
              controller: vehicleBrandcontroller,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.black,
              style: TextStyle(
                color: Colors.black, // This changes the user's input text color
              ),
              decoration: InputDecoration(
                hintText: "Toyota, Ford, etc",
                hintStyle: TextStyle(color: Appcolors.Grey_2),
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
          HammersmithOne("Vehicle Model", Appcolors.white, 16, 0),
          SizedBox(
            height: 35,
            width: 200,
            child: TextField(
              controller: vehicleModelcontroller,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.black,
              style: TextStyle(
                color: Colors.black, // This changes the user's input text color
              ),
              decoration: InputDecoration(
                hintText: "Vios, Everest, etc",
                hintStyle: TextStyle(color: Appcolors.Grey_2),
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
          HammersmithOne("Vehicle Color", Appcolors.white, 16, 0),

          Selectcardropdown(getvehiclecolor: getvehiclecolor),
          SizedBox(height: 10),
          Container(
            width: 250,
            height: 75,
            decoration: BoxDecoration(
              color: Appcolors.white,
              borderRadius: BorderRadius.all(Radius.circular(7)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10.0, 4, 10, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Lato("PLATE NUMBER ", Appcolors.defButtonColor, 17, 0),

                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    width: 200,
                    child: TextField(
                      controller: vehiclePlatenumbercontroller,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,
                      style: TextStyle(
                        color: Colors
                            .black, // This changes the user's input text color
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,

                        fillColor: Appcolors.Grey_2,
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
          SizedBox(height: 7),
          ElevatedButton(
            onPressed: () async {
              widget.toggleLoading(true);
              String vehicleType = vehicleTypecontroller.text.trim();

              String vehicleBrand = vehicleBrandcontroller.text.trim();
              String vehicleModel = vehicleModelcontroller.text.trim();
              String vehiclePlatenumber = vehiclePlatenumbercontroller.text
                  .trim();
              String vehicleColor = selectedvehicleColor;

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

                vehicleBrandcontroller.clear();
                vehicleModelcontroller.clear();
                vehiclePlatenumbercontroller.clear();
                Navigator.pop(context);
              }
              widget.toggleLoading(false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  30,
                ), // bigger = more rounded
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
            ),
            child: boldlato('Save', Appcolors.defButtonColor, 14, 1.5),
          ),
        ],
      ),
    );
  }
}

class Selectcardropdown extends StatefulWidget {
  final void Function(String vehiclecarcolor) getvehiclecolor;

  const Selectcardropdown({required this.getvehiclecolor, super.key});

  @override
  State<Selectcardropdown> createState() => _SelectcardropdownState();
}

class _SelectcardropdownState extends State<Selectcardropdown> {
  String userSelectedColor = "null";

  String customcarcolor = "Custom";

  void updatecustomcarcolor(String newcolor) {
    setState(() {
      customcarcolor = newcolor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
      label: userSelectedColor == "null"
          ? Lato("Select car color", Appcolors.black, 16, 0)
          : boldlato("", Appcolors.white, 18, 0),
      menuHeight: 200,
      trailingIcon: Icon(
        Icons.arrow_drop_down,
        color: Appcolors.black,
        size: 26,
      ),
      selectedTrailingIcon: Icon(
        Icons.arrow_left,
        color: Appcolors.black,
        size: 26,
      ),
      width: 200,
      textStyle: TextStyle(color: Appcolors.black),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(Colors.white),
        elevation: WidgetStateProperty.all(10),

        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),

      // This property styles the "top box"
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Appcolors.white, // Background color of the box
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        labelStyle: TextStyle(color: Appcolors.Grey_3),
      ),

      dropdownMenuEntries: <DropdownMenuEntry<String>>[
        DropdownMenuEntry(
          value: "White",
          //label is what is shown when user selects
          label: "⚪ White",
          //label wiget overrites the label
          labelWidget: Lato("⚪ White", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: "Black",
          label: "⚫ Black",
          labelWidget: Lato("⚫ Black", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: "Grey",
          label: "🔘 Grey",
          labelWidget: Lato("🔘 Grey", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: "Blue",
          label: "🔵 Blue",
          labelWidget: Lato("🔵 Blue", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: "Red",
          label: "🔴 Red",
          labelWidget: Lato("🔴 Red", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: "Green",
          label: "🟢 Green",
          labelWidget: Lato("🟢 Green", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: "Brown",
          label: "🟤 Brown",
          labelWidget: Lato("🟤 Brown", Appcolors.black, 15, 0),
        ),

        DropdownMenuEntry(
          value: "Yellow",
          label: "🟡 Yellow",
          labelWidget: Lato("🟡 Yellow", Appcolors.black, 15, 0),
        ),
        DropdownMenuEntry(
          value: customcarcolor,
          label: "🌈 $customcarcolor",
          labelWidget: Lato("🌈 $customcarcolor", Appcolors.black, 15, 0),
        ),
      ],
      onSelected: (selected) {
        if (selected == customcarcolor) {
          // 1. Open the dialog
          DialogService.CustomColor(context, (String confirmedColor) {
            // 2. This code ONLY runs AFTER the user hits "Confirm" in the dialog
            setState(() {
              //cahnages the Color being displayed outside the display
              userSelectedColor = confirmedColor;
              //changes the VALUE, Label inside the dropdown

              customcarcolor = confirmedColor;
            });
            // 3. Send the actual typed color back to the main form
            widget.getvehiclecolor(confirmedColor);
          });
        } else if (selected != null) {
          setState(() {
            userSelectedColor = selected;
            widget.getvehiclecolor(userSelectedColor);
          });
        }
      },
    );
  }
}

class VehicleBanner extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;

  const VehicleBanner({
    required this.phonewidth,
    required this.phoneheight,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: phoneheight * 0.07),
      child: Container(
        height: 93,
        width: phonewidth * 0.8,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          color: Appcolors.defBGcolor,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            children: [
              HammersmithOne("Vehicles", Appcolors.defButtonColor, 40, 0),

              Expanded(
                child: SizedBox(
                  height:
                      120, // Give it a fixed height so the Row knows the limits!
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top:
                            -phoneheight *
                            0.32, // Adjust these to get your "cut off" look
                        right: -170,

                        child: Image.asset(
                          "assets/DesPngs/SoloCar.png",
                          width:
                              phonewidth *
                              1, // Slightly wider than its container
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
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

class DialogService {
  static void CustomColor(
    BuildContext context,
    void Function(String newcolor) updatecustomcarcolor,
  ) {
    final TextEditingController customCarColorController =
        TextEditingController();
    AwesomeDialog(
      context: context,
      dialogType: DialogType.noHeader,
      animType: AnimType.bottomSlide,

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Enter Custom Color',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Enter your car\'s custom color below:',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: customCarColorController,

              decoration: InputDecoration(
                hintText: 'Enter Color',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                // Lock icon
              ),
            ),
          ],
        ),
      ),

      btnCancelOnPress: () {}, // Simply closes the dialog
      btnOkOnPress: () {
        if (customCarColorController.text.isEmpty) {
          showBeautifulSnackBar(
            context,
            message: "Color cannot Be empty",
            type: SnackBarType.error,
          );
        } else {
          showBeautifulSnackBar(
            context,
            message: "Success",
            type: SnackBarType.success,
          );
          updatecustomcarcolor(customCarColorController.text.trim());
        }
      },
      btnOkText: 'Confirm',
      btnOkColor: Colors.greenAccent,
      btnCancelText: 'Cancel',
      btnCancelColor: Colors.redAccent,
      // Customizing the header icon color for a "warning" feel
    ).show();
  }
}
