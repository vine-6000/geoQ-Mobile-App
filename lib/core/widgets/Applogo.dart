import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Applogo extends StatelessWidget {
  final double width;
  final Color color;

  const Applogo({Key? key, required this.width, required this.color})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
        color: Colors.transparent,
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

            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
        ),
        const SizedBox(height: 3),
        Container(
          width: width * 0.55,
          height: width * 0.055,
          decoration: BoxDecoration(
            color: color,

            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
        ),
        const SizedBox(height: 3),
        Container(
          width: width * 0.33,
          height: width * 0.055,
          decoration: BoxDecoration(
            color: color,

            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
        ),
      ],
    );
  }
}
