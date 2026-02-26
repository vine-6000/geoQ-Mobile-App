import 'package:flutter/material.dart';

import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';

import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

import 'CarBackend.dart';

class EditCarUi extends StatefulWidget {
  const EditCarUi({super.key});

  @override
  State<EditCarUi> createState() => _EditCarUiState();
}

class _EditCarUiState extends State<EditCarUi> {
  bool isloading = false;
  late Future<Map<String, dynamic>?> _carFuture;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      // 1. Get the argument safely (cast to String? with a question mark)
      final String? platenum =
          ModalRoute.of(context)?.settings.arguments as String?;
      debugPrint(platenum);

      if (platenum != null) {
        // 2. Normal case: We have a plate number
        _carFuture = getusercar(platenum);
      } else {
        // 3. Error case: No plate number found.
        // We initialize the future with null so Error 2 goes away.
        _carFuture = Future.value(null);
        debugPrint("Navigated to EditCarUi without arguments!");
      }

      _isInitialized = true;
    }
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
        backgroundColor: Colors.white,
        body: FutureBuilder<Map<String, dynamic>?>(
          future: _carFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: Loadingwidget());
            }

            // STATE 2: Error
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }
            if (snapshot.hasData && snapshot.data != null) {
              final carData = snapshot.data!;
              return Stack(
                children: [
                  Positioned(
                    bottom: phoneheight * 0.14,
                    child: filloutpanel(
                      phonewidth: phonewidth,
                      phoneheight: phoneheight,
                      toggleLoading: toggleLoading,
                      car: carData,
                    ),
                  ),
                  VehicleBanner(
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                  ),
                  geoQ2_withbutton(
                    phonewidth: phonewidth,
                    phoneheight: phoneheight,
                    context: context,
                  ),
                  Positioned(
                    top:
                        -phoneheight *
                        0.26, // Adjust these to get your "cut off" look
                    right: -120,

                    child: Image.asset(
                      "assets/DesPngs/SoloCar.png",
                      width:
                          phonewidth * 1, // Slightly wider than its container
                      fit: BoxFit.contain,
                    ),
                  ),
                  isloading ? Loadingwidget() : SizedBox.shrink(),
                ],
              );
            }
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  boldlato(
                    "It appears this car doesent exists",
                    Appcolors.black,
                    22,
                    0,
                  ),

                  SizedBox(height: 10),
                  Lato("Something might've went wrong", Appcolors.black, 17, 0),
                ],
              ),
            );
          },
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

class filloutpanel extends StatelessWidget {
  final void Function(bool value) toggleLoading;
  final int phonewidth;
  final int phoneheight;
  final Map<String, dynamic> car;
  const filloutpanel({
    required this.toggleLoading,
    required this.phoneheight,
    required this.phonewidth,
    required this.car,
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
                child: TextfieldsandTexts(
                  toggleLoading: toggleLoading,
                  car: car,
                ),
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
  final Map<String, dynamic> car;
  const TextfieldsandTexts({
    required this.toggleLoading,
    required this.car,
    super.key,
  });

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

  @override
  void initState() {
    super.initState();
    // Set the initial values so the user doesn't have to re-type existing info
    vehicleTypecontroller = TextEditingController(
      text: widget.car["vehicleType"],
    );
    vehicleBrandcontroller = TextEditingController(
      text: widget.car["vehicleBrand"],
    );
    vehicleModelcontroller = TextEditingController(
      text: widget.car["vehicleModel"],
    );
    vehiclePlatenumbercontroller = TextEditingController(
      text: widget.car["Platenumber"],
    );

    // Set the initial color if it exists
    selectedvehicleColor = widget.car["vehicleColor"] ?? "none";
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
          HammersmithOne("EDIT VEHICLE INFORMATION", Appcolors.white, 22, 0),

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

          Selectcardropdown(
            getvehiclecolor: getvehiclecolor,
            vehiclecolor: widget.car["vehicleColor"],
          ),
          SizedBox(height: 10),
          Container(
            width: 300,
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
                  Lato(
                    "PLATE NUMBER (Cannot edit)",
                    Appcolors.defButtonColor,
                    17,
                    0,
                  ),

                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    width: 200,
                    child: TextField(
                      enabled: false,
                      controller: vehiclePlatenumbercontroller,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: Appcolors.black,

                      style: TextStyle(
                        color: Colors
                            .grey[20], // This changes the user's input text color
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
                  message: "Car info successfuly edited!",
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
            child: boldlato('Save changes', Appcolors.defButtonColor, 14, 1.5),
          ),
        ],
      ),
    );
  }
}

class Selectcardropdown extends StatefulWidget {
  final void Function(String vehiclecarcolor) getvehiclecolor;
  final String vehiclecolor;

  const Selectcardropdown({
    required this.getvehiclecolor,
    required this.vehiclecolor,
    super.key,
  });

  @override
  State<Selectcardropdown> createState() => _SelectcardropdownState();
}

class _SelectcardropdownState extends State<Selectcardropdown> {
  String? userSelectedColor;
  String customcarcolor = "Custom";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    //this is so ass Logic bruh T-T
    if (widget.vehiclecolor == "White" ||
        widget.vehiclecolor == "Black" ||
        widget.vehiclecolor == "Grey" ||
        widget.vehiclecolor == "Blue" ||
        widget.vehiclecolor == "Red" ||
        widget.vehiclecolor == "Green" ||
        widget.vehiclecolor == "Brown" ||
        widget.vehiclecolor == "Yellow") {
      debugPrint("widget.vehiclecolor = ${widget.vehiclecolor}");
    } else {
      debugPrint("NA PRINT TOH VER 2");
      userSelectedColor = widget.vehiclecolor;
      customcarcolor = widget.vehiclecolor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
      initialSelection: userSelectedColor ?? widget.vehiclecolor,

      label: null,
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
              String formatColor(String input) {
                final trimmed = input.trim();
                if (trimmed.isEmpty) return trimmed;

                final lower = trimmed.toLowerCase();
                return lower[0].toUpperCase() + lower.substring(1);
              }

              confirmedColor = formatColor(confirmedColor);
              customcarcolor = confirmedColor;

              userSelectedColor = confirmedColor;
            });
            // 3. Send the actual typed color back to the main form

            widget.getvehiclecolor(confirmedColor);
          });
        } else if (selected != null) {
          setState(() {
            userSelectedColor = selected;
            widget.getvehiclecolor(userSelectedColor!);
          });
        }
      },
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
            message: "Custom Color cannot Be empty",
            type: SnackBarType.error,
          );
        } else {
          showBeautifulSnackBar(
            context,
            message: "Custom Color Accepted!",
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
            ],
          ),
        ),
      ),
    );
  }
}
