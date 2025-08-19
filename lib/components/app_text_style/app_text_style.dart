import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static TextStyle heading(BuildContext context) => GoogleFonts.interTight(
        fontSize: 33,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).primaryColor,
      );

  static TextStyle body(BuildContext context) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: Theme.of(context).textTheme.bodyMedium?.color,
      );

  static TextStyle cta(BuildContext context) => GoogleFonts.interTight(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        shadows: const [
          Shadow(
            color: Color(0xFF393E42),
            offset: Offset(0.0, 3.0),
            blurRadius: 6.0,
          )
        ],
      );
}
