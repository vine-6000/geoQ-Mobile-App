import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Applogo extends StatelessWidget {
  final double width;
  final Color color;
  final Color deccolor;

  const Applogo({
    Key? key,
    required this.width,
    required this.color,
    required this.deccolor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MediaQuery.removeViewInsets(
      context: context,
      removeBottom: true,
      child: SizedBox(
        width: width,
        child: Container(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Horizontal lines decoration
              _buildLines(),

              // Main text
              Row(
                children: [
                  Text(
                    'g',
                    style: GoogleFonts.lato(
                      decorationThickness: 1.5,
                      fontSize: width * 0.36,
                      fontWeight: FontWeight.w900,
                      color: color,
                      height: 1,
                    ),
                  ),
                  SizedBox(width: 1.5),
                  Text(
                    'eoQ',
                    style: GoogleFonts.lato(
                      letterSpacing: 1.5,
                      decoration: TextDecoration.underline,
                      decorationColor: deccolor,
                      decorationThickness: 0.8,
                      fontSize: width * 0.36,
                      fontWeight: FontWeight.w900,
                      color: color,
                      height: 1,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              // Subtitle
              Align(
                alignment: AlignmentGeometry.topRight,
                child: SizedBox(
                  width: width * 0.8,
                  child: Text(
                    'smart queue',
                    style: GoogleFonts.padauk(
                      fontSize: width * 0.14,
                      color: color,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLines() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: width * 0.8,
          height: width * 0.055,

          decoration: BoxDecoration(
            color: color,

            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        const SizedBox(height: 3),
        Container(
          width: width * 0.55,
          height: width * 0.055,
          decoration: BoxDecoration(
            color: color,

            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        const SizedBox(height: 3),
        Container(
          width: width * 0.33,
          height: width * 0.055,
          decoration: BoxDecoration(
            color: color,

            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      ],
    );
  }
}

class NEWandImprovedApplogo extends StatelessWidget {
  final double width;
  final Color color;
  final Color deccolor;

  const NEWandImprovedApplogo({
    Key? key,
    required this.width,
    required this.color,
    required this.deccolor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: width,
      color: Colors.transparent,
      child: SizedBox.expand(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(top: 0, left: 0, child: _buildLines()),
            Positioned(top: 12, left: 0, child: geoQ(context)),
            (width < 125)
                ? Positioned(top: 63, left: 27, child: underline())
                : Positioned(
                    top: width * 0.52,
                    left: width * 0.25,
                    child: underline(),
                  ),

            Positioned(top: 62, right: 0, child: smart_queue()),
          ],
        ),
      ),
    );
  }

  Widget underline() {
    return Container(height: width * 0.0159, width: width * 0.9, color: color);
  }

  Widget smart_queue() {
    return Text(
      'smart queue',
      style: GoogleFonts.padauk(
        fontSize: width * 0.14,
        color: color,
        letterSpacing: 0.1,
      ),
    );
  }

  Widget geoQ(BuildContext context) {
    return MediaQuery.removeViewInsets(
      context: context,
      removeBottom: true,
      child: Row(
        children: [
          Text(
            'g',
            style: GoogleFonts.lato(
              letterSpacing: 1.5,

              fontSize: width * 0.45,
              fontWeight: FontWeight.w700,
              color: color,
              height: 1,
            ),
          ),
          Text(
            'eoQ',
            style: GoogleFonts.lato(
              letterSpacing: 1.5,

              fontSize: width * 0.36,
              fontWeight: FontWeight.w900,
              color: color,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLines() {
    double linethickness = 7;
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: width * 0.80,
            height: linethickness,

            decoration: BoxDecoration(
              color: color,

              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
          ),
          const SizedBox(height: 3),
          Container(
            width: width * 0.55,
            height: linethickness,
            decoration: BoxDecoration(
              color: color,

              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
          ),
          const SizedBox(height: 3),
          Container(
            width: width * 0.33,
            height: linethickness,
            decoration: BoxDecoration(
              color: color,

              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
          ),
        ],
      ),
    );
  }
}
