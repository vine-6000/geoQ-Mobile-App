import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';

import '../../core/Decoration/Colors.dart';
import '../../core/widgets/Applogo.dart';
import 'package:flutter/gestures.dart';
import '../../core/routes/app_routes.dart';
import 'dart:math' as math;

class Oppenningpage extends StatefulWidget {
  const Oppenningpage({super.key});

  @override
  State<Oppenningpage> createState() => _OppenningpageState();
}

class _OppenningpageState extends State<Oppenningpage> {
  @override
  Widget build(BuildContext context) {
    double pheight = MediaQuery.of(context).size.height;
    double pwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Appcolors.defBGcolor,
      body: Stack(
        children: [
          Positioned(
            bottom: -30,
            left: -100,
            child: Transform.rotate(
              angle: math.pi / 7,
              child: Image.asset(
                'assets/DesPngs/Cargovroom.png',
                width: pwidth * 1,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),

          Positioned(
            top: pheight * 0.05,
            left: -40,
            child: Transform.rotate(
              angle: 0,
              child: Image.asset(
                'assets/DesPngs/5andbike.png',
                width: MediaQuery.of(context).size.width * 1.2,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          Center(
            child: NEWandImprovedApplogo(
              width: 110.0,
              color: Appcolors.defButtonColor,
              deccolor: Appcolors.defButtonColor,
            ),
          ),

          Center(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height * 0.2,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Getstatedbutton(),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),

                  Aboutus(),
                  Termsofuse(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Getstatedbutton extends StatelessWidget {
  const Getstatedbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.getstarted);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.defButtonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5), // bigger = more rounded
        ),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      ),
      child: Text(
        'Get Started',
        style: GoogleFonts.lato(
          textStyle: TextStyle(
            color: Appcolors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class Aboutus extends StatelessWidget {
  const Aboutus({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showBeautifulSnackBar(
          context,
          message: "This part isnt finished yet sorry :<",
          type: SnackBarType.error,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.defButtonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5), // bigger = more rounded
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      ),
      child: Text(
        'About us',
        style: GoogleFonts.lato(
          textStyle: TextStyle(
            color: Appcolors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class Termsofuse extends StatelessWidget {
  const Termsofuse({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectableText.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Terms Of Use and Privacy Policies',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                Navigator.pushNamed(context, "");
              },
          ),
        ],
      ),
    );
  }
}

// class Rectangle extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint paint = Paint();
//     paint.color = Appcolors.black;
//     // paint.style = PaintingStyle.fill;
//     paint.strokeWidth = 5.0;
//     paint.style = PaintingStyle.stroke;

//     final a = Offset(size.width * 0.2, size.height * 0.2);
//     final b = Offset(size.width * 0.8, size.height * 0.8);

//     canvas.drawRect(Rect.fromPoints(a, b), paint);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return false;
//   }
// }

// class Line extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint paint = Paint();
//     paint.color = Appcolors.black;
//     paint.style = PaintingStyle.fill;
//     paint.strokeWidth = 10.0;

//     canvas.drawLine(
//       Offset(size.width * 0.1, size.height * 0.5),
//       Offset(size.width * 0.9, size.height * 0.1),
//       paint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return false;
//   }
// }
