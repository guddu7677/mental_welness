import 'package:flutter/material.dart';

class AppFonts {
  static const String monaSans = "mona-sans";
}

class AppTextstyle {
  static const TextStyle appbartitle = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 20,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle black18bold = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 18,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle black16bold = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 16,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle black14bold = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 14,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle black12semibold = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 12,
    color: Colors.black,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle black12normal = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 12,
    color: Colors.black,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle grey12 = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 12,
    color: Color(0xFF7A8C8D),
  );

  static const TextStyle grey14 = TextStyle(
    fontFamily: AppFonts.monaSans,
    fontSize: 14,
    color: Color(0xFF7A8C8D),
  );
}