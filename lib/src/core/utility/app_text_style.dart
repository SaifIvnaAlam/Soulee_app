import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static final TextStyle buttonText = GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 1.0,
    letterSpacing: 0.0,
    color: Colors.white,
  );
  static final TextStyle bodyPeragraphGray = GoogleFonts.poppins(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.0, // 100% line height
    letterSpacing: 0.0,
    color: const Color(0xFF898989),
  );
}
