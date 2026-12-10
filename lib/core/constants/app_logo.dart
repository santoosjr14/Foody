import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.color = Colors.white, this.size = 60});

  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Text(
      'FOODY',
      style: GoogleFonts.luckiestGuy(color: color, fontSize: size, height: 0.8),
    );
  }
}
