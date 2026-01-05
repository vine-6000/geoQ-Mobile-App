import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';

class Lato extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;

  Lato(this.text, this.color, this.size, this.letterSpacing, {super.key});
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.lato(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.bold,
          height: 0,
        ),
      ),
    );
  }
}

class Poppinstyle extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const Poppinstyle(
    this.text,
    this.color,
    this.size,
    this.letterSpacing, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.bold,
          height: 0,
        ),
      ),
    );
  }
}

class boldlato extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const boldlato(
    this.text,
    this.color,
    this.size,
    this.letterSpacing, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.lato(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w900,
          height: 0,
        ),
      ),
    );
  }
}

class Quicksand extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const Quicksand(
    this.text,
    this.color,
    this.size,
    this.letterSpacing, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.quicksand(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class HammersmithOne extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const HammersmithOne(
    this.text,
    this.color,
    this.size,
    this.letterSpacing, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.hammersmithOne(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class Geologica extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const Geologica(
    this.text,
    this.color,
    this.size,
    this.letterSpacing, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.geologica(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
