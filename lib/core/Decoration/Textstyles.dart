import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Lato extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;

  const Lato(this.text, this.color, this.size, this.letterSpacing, {super.key});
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

class Geologicabold extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const Geologicabold(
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
      maxLines: 1,
      style: GoogleFonts.geologica(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}

class Geologicaboldnotalic extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;
  const Geologicaboldnotalic(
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
      maxLines: 1,
      style: GoogleFonts.geologica(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class Geologicaplain extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;

  const Geologicaplain(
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
      maxLines: 1,
      style: GoogleFonts.geologica(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
        ),
      ),
    );
  }
}

class Termsandconditionsstyle extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;

  const Termsandconditionsstyle(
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
      softWrap: true, // Crucial for multi-line text
      overflow: TextOverflow.visible,
      style: GoogleFonts.geologica(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w300
        ),
      ),
    );
  }
}

class Geologicasemibold extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final double letterSpacing;

  const Geologicasemibold(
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
      maxLines: 1,
      style: GoogleFonts.geologica(
        textStyle: TextStyle(
          letterSpacing: letterSpacing,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
