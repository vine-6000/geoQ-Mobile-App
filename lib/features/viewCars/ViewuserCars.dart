import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';
import 'package:mobile_geofencing_app/core/routes/app_routes.dart';
import 'package:mobile_geofencing_app/core/widgets/CustombottomnavBar.dart';
import 'package:mobile_geofencing_app/core/widgets/Loadingwidget.dart';
import 'package:mobile_geofencing_app/core/widgets/Refreshbutton.dart';
import 'package:mobile_geofencing_app/core/widgets/backbutton.dart';

import 'CarBackend.dart';

import 'package:mobile_geofencing_app/features/Home/Homepage.dart';
class ViewuserCars extends StatefulWidget {
  const ViewuserCars({super.key});

  @override
  State<ViewuserCars> createState() => _ViewuserCarsState();
}

class _ViewuserCarsState extends State<ViewuserCars> {
  String username = "no user";
  int amountCarsToGenerate = 0;
  String Cars = "";
  bool isloading = true;
  Map<dynamic, dynamic> cars = {};

  @override
  void initState() {
    super.initState();
    getdata();
  }

  Future<String?> getdata() async {
    Map<String, dynamic>? userdata = await returnUserInfo();
    setState(() {
      isloading = true;
    });

    if (userdata == null) {
      debugPrint("User data is null");

      setState(() {
        isloading = false;
      });
      return "User data is null";
    }
    username = userdata["displayName"];

    //assign the usercarsdata to the variable cars

    if (userdata['userCars'] == null) {
      debugPrint("User cars is null");
       setState(() {
        isloading = false;
      });
      return "User cars is null";
    }
    cars = userdata['userCars'] as Map<dynamic, dynamic>;
    //check if the ammount is right
    debugPrint(" the ammount of cars this user has is ${cars.length}");

    amountCarsToGenerate = cars.length;
    setState(() {
      isloading = false;
    });

    return null;
  }

  @override
  Widget build(BuildContext context) {
    int phonewidth = MediaQuery.of(context).size.width.toInt();
    int phoneheight = MediaQuery.of(context).size.height.toInt();

    return Scaffold(
      backgroundColor: Appcolors.lighterdefBGcolor,

      body: Stack(
        children: [
          backbutton(context, phoneheight, ),

          amountCarsToGenerate != 0
              ? ListofCars(
                  cars: cars,
                  phonewidth: phonewidth,
                  phoneheight: phoneheight,
                  amountCarsToGenerate: amountCarsToGenerate,
                )
              : Donthavecaryet(
                  phonewidth: phonewidth,
                  phoneheight: phoneheight,
                ),
          VehicleBanner(
            phonewidth: phonewidth,
            phoneheight: phoneheight,
            username: username,
          ),
          Refreshbutton(phoneheight: phoneheight, onRefresh: getdata),
          amountCarsToGenerate != 0
              ? Positioned(
                  bottom: phoneheight * 0.15,
                  left: 30,
                  child: Addcarbutton(),
                )
              : Positioned(
                  bottom: phoneheight * 0.15,
                  left: 30,
                  child: Registerfirstcarbutton(),
                ),

          isloading ? Loadingwidget() : SizedBox.shrink(),
        ],
      ),
    );
  }
}

class Donthavecaryet extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  const Donthavecaryet({
    required this.phonewidth,
    required this.phoneheight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          boldlato("It appears you don't have any", Appcolors.black, 22, 0),
          boldlato("registered cars yet", Appcolors.black, 22, 0),
          SizedBox(height: 10),
          Lato("Would you like to register one?", Appcolors.black, 17, 0),
        ],
      ),
    );
  }
}

class Registerfirstcarbutton extends StatefulWidget {
  const Registerfirstcarbutton({super.key});

  @override
  State<Registerfirstcarbutton> createState() => _RegisterfirstcarbuttonState();
}

class _RegisterfirstcarbuttonState extends State<Registerfirstcarbutton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    // 1. Setup the controller (duration is the speed of the flicker)
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    // 2. Define the color range
    _colorAnimation = ColorTween(
      begin: Appcolors.defBGcolor,
      end: Colors.white,
    ).animate(_controller);

    // 3. Make it repeat back and forth
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose(); // Always clean up controllers!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.addcars);
          },
          style: ElevatedButton.styleFrom(
            // Use the animated value here
            backgroundColor: _colorAnimation.value,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          ),
          child: Geologicaplain('+ Register first car', Appcolors.black, 18, .5),
        );
      },
    );
  }
}

class VehicleBanner extends StatelessWidget {
  final int phonewidth;
  final int phoneheight;
  final String username;
  const VehicleBanner({
    required this.phonewidth,
    required this.phoneheight,
    required this.username,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: phoneheight * 0.1),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              HammersmithOne("Vehicles", Appcolors.defButtonColor, 40, 0),
              Geologica(
                "All of $username's Vehicles",
                Appcolors.black,
                16.5,
                0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListofCars extends StatefulWidget {
  final int phonewidth;
  final int phoneheight;
  final int amountCarsToGenerate;
  final Map<dynamic, dynamic> cars;
  const ListofCars({
    required this.phonewidth,
    required this.phoneheight,
    required this.amountCarsToGenerate,
    required this.cars,
    super.key,
  });

  @override
  State<ListofCars> createState() => _ListofCarsState();
}

class _ListofCarsState extends State<ListofCars> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, widget.phoneheight * 0.25, 10, 0),
      child: SizedBox(
        width: widget.phonewidth * 0.9,
        height: widget.phoneheight * 0.5,

        child: ListView.builder(
          padding: EdgeInsets.zero, // <--- Add this line to remove the top gap

          itemCount:
              widget.amountCarsToGenerate, // Specifies the number of items
          itemBuilder: (context, index) {
            Map<dynamic, dynamic> cardatavalue =
                widget.cars.values.elementAt(index) as Map<dynamic, dynamic>;

            // Builds the widget for each visible item
            return Car(
              cartype: cardatavalue["vehicleType"] ?? "Unknown",
              carcolor: cardatavalue["vehicleColor"] ?? "Unknown",
              carmodel: cardatavalue["vehicleModel"] ?? "Unknown",
              platenumber: cardatavalue["Platenumber"] ?? "No Plate",
            );
          },
        ),
      ),
    );
  }
}

class Addcarbutton extends StatelessWidget {
  const Addcarbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.addcars);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.defBGcolor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // bigger = more rounded
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      ),
      child: Geologicaplain('+ Additional car', Appcolors.black, 18, .5),
    );
  }
}

class Car extends StatefulWidget {
  final String cartype;
  final String carcolor;
  final String carmodel;
  final String platenumber;

  const Car({
    required this.cartype,
    required this.carcolor,
    required this.carmodel,
    required this.platenumber,

    super.key,
  });

  @override
  State<Car> createState() => _CarState();
}

class _CarState extends State<Car> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Container(
        width: 300,
        height: 120,

        decoration: BoxDecoration(
          color: Appcolors.defButtonColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 100,
              height: 90,
              color: Appcolors.Grey_1,
              child: Center(child: Text("user's Car")),
            ),
            SizedBox(width: 20),
            // expanded takes up exactly as much room as the text needs.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Geologicaboldnotalic(widget.cartype, Appcolors.white, 20, 0),
                  SizedBox(width: 5),
                  Geologicaplain(widget.carcolor, Appcolors.white, 18, 0),
                  SizedBox(width: 5),
                  Geologicaplain(widget.carmodel, Appcolors.white, 18, 0),
                  SizedBox(height: 5),
                  Geologicaboldnotalic(
                    widget.platenumber,
                    Appcolors.white,
                    16,
                    0,
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),

            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 30,
                  width: 70,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "AppRoutes.viewcars");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // bigger = more rounded
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 0,
                      ),
                    ),
                    child: Geologicabold(
                      ' edit ',
                      Appcolors.defButtonColor,
                      14,
                      .5,
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "AppRoutes.viewcars");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // bigger = more rounded
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                    ),
                    child: Geologicabold(
                      'remove',
                      Appcolors.defButtonColor,
                      14,
                      .5,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 15),
          ],
        ),
      ),
    );
  }
}

// class PanelTexts extends StatefulWidget {
//   final String vehBrand;
//   final String vehModel;
//   final String veh
//   const PanelTexts({
    
//     super.key});

//   @override
//   State<PanelTexts> createState() => _PanelTextsState();
// }

// class _PanelTextsState extends State<PanelTexts> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(

//     );
//   }
// }