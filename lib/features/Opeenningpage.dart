import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';

import '../core/routes/app_routes.dart';
import '../core/Decoration/Colors.dart';
import '../core/widgets/Applogo.dart';

import 'package:flutter/gestures.dart';

class Oppenningpage extends StatefulWidget {
  const Oppenningpage({super.key});

  @override
  State<Oppenningpage> createState() => _OppenningpageState();
}

class _OppenningpageState extends State<Oppenningpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.defBGcolor,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            NEWandImprovedApplogo(
              width: 110.0,
              color: Appcolors.defButtonColor,
              deccolor: Appcolors.defButtonColor,
            ),

            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height * 0.2,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Getstatedbutton(context),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),

                  Aboutus(context),
                  Termsofuse(context),
                ],
              ),
            ),

            // Align(
            //   alignment: Alignment.topCenter,
            //   child: Container(
            //     color: Colors.grey.shade600,
            //     width: MediaQuery.of(context).size.width * 0.8,
            //     height: MediaQuery.of(context).size.height * 0.3,
            //     child: CustomPaint(painter: Rectangle()),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

Widget Getstatedbutton(BuildContext context) {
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

Widget Aboutus(BuildContext context) {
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

Widget Termsofuse(BuildContext context) {
  return SelectableText.rich(
    TextSpan(
      children: [
        TextSpan(
          text: 'Terms Of Use and Privace Policies',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              Navigator.pushNamed(context, "");
            },
        ),
      ],
    ),
  );
}

class Rectangle extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.color = Appcolors.black;
    // paint.style = PaintingStyle.fill;
    paint.strokeWidth = 5.0;
    paint.style = PaintingStyle.stroke;

    final a = Offset(size.width * 0.2, size.height * 0.2);
    final b = Offset(size.width * 0.8, size.height * 0.8);

    canvas.drawRect(Rect.fromPoints(a, b), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class Line extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.color = Appcolors.black;
    paint.style = PaintingStyle.fill;
    paint.strokeWidth = 10.0;

    canvas.drawLine(
      Offset(size.width * 0.1, size.height * 0.5),
      Offset(size.width * 0.9, size.height * 0.1),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
