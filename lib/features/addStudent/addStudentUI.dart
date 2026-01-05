import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/widgets/HelloWelcomebanner.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/core/widgets/geoQbottombar.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';
import 'package:mobile_geofencing_app/features/addStudent/addStudentBackend.dart';

class Addstudentui extends StatefulWidget {
  const Addstudentui({super.key});

  @override
  State<Addstudentui> createState() => _AddstudentuiState();
}

class _AddstudentuiState extends State<Addstudentui> {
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
        height: 460,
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
  TextEditingController stuFirstNamecontroller = TextEditingController();
  TextEditingController stuLastNamecontroller = TextEditingController();
  TextEditingController stuGradeLevelcontroller = TextEditingController();
  TextEditingController stuLRNcontroller = TextEditingController();
  TextEditingController relofGuarcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          HammersmithOne("STUDENT INFORMATION", Appcolors.black, 22, 0),

          Geologica(
            "to be filled out by parent or driver",
            Appcolors.black,
            14,
            0,
          ),
          SizedBox(height: 10),
          HammersmithOne("Student's First name", Appcolors.black, 16, 0),
          SizedBox(
            height: 35,
            width: 200,
            child: TextField(
              controller: stuFirstNamecontroller,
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
          HammersmithOne("Student's Last name", Appcolors.black, 16, 0),
          SizedBox(
            height: 35,
            width: 200,
            child: TextField(
              controller: stuLastNamecontroller,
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
          HammersmithOne("Student's Grade level", Appcolors.black, 16, 0),
          SizedBox(
            height: 35,
            width: 100,
            child: TextField(
              controller: stuGradeLevelcontroller,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Appcolors.black,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                children: [
                  Row(
                    children: [
                      Lato("Student LRN  ", Appcolors.white, 15, 0),
                      Lato("(student number)", Appcolors.white, 14, 0),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      SizedBox(
                        height: 35,
                        width: 100,
                        child: TextField(
                          controller: stuLRNcontroller,
                          textAlignVertical: TextAlignVertical.center,
                          cursorColor: Appcolors.black,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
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
                              borderRadius: BorderRadius.all(
                                Radius.circular(4.0),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Column(
                        children: [
                          Lato("*found at the back", Appcolors.white, 12, 1),
                          Lato("of the student ID", Appcolors.white, 12, 1),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          HammersmithOne("Relation to student", Appcolors.black, 16, 0),
          Row(
            children: [
              SizedBox(
                height: 35,
                width: 120,
                child: TextField(
                  controller: relofGuarcontroller,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: Appcolors.black,

                  decoration: InputDecoration(
                    hintText: "Relative/Driver",

                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                    isDense: true,
                    filled: true,
                    fillColor: Appcolors.white,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 0,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 55),
              ElevatedButton(
                onPressed: () async {
                  widget.toggleLoading(true);
                  String stuFirstName = stuFirstNamecontroller.text.trim();
                  String stuLastName = stuLastNamecontroller.text.trim();
                  String stuGradeLevel = stuGradeLevelcontroller.text.trim();

                  String stuLRN = stuLRNcontroller.text.trim();
                  String relationshipToStudent = relofGuarcontroller.text
                      .trim();

                  String? errmessage = await addStudentInfo(
                    stuFirstName,
                    stuLastName,
                    stuGradeLevel,
                    stuLRN,
                    relationshipToStudent,
                  );
                  if (!mounted) return;
                  if (errmessage != null) {
                    showBeautifulSnackBar(
                      context,
                      message: errmessage,
                      type: SnackBarType.error,
                    );
                  } else {
                    showBeautifulSnackBar(
                      context,
                      message: "Successfully Added to Database!",
                      type: SnackBarType.success,
                    );
                    stuFirstNamecontroller.clear();
                    stuLastNamecontroller.clear();
                    stuGradeLevelcontroller.clear();
                    stuLRNcontroller.clear();
                    relofGuarcontroller.clear();
                  }
                  widget.toggleLoading(false);

                  //add the info to the data base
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
                child: boldlato('Save', Appcolors.white, 14, 1.5),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
