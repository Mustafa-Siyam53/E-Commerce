// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

const String splashAssetLink = 'assets/SplashScreen';

Widget next_prev_getStarted({
  required String text,
  required VoidCallback onTap,
  bool isPrevNotRequired = false,
}) {
  final Color textColor = (text == 'Next' || text == 'Get Started')
      ? const Color(0xFFF83758)
      : const Color(0xFFC4C4C4);
  if (isPrevNotRequired) {
    return Opacity(
      opacity: 0,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  return InkWell(
    onTap: onTap,
    child: Text(
      text,
      style: TextStyle(
        color: textColor,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
