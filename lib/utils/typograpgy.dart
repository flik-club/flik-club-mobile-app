import 'package:flutter/material.dart';

String _FONT_FAMILY = 'Muli';

class Typogaphy {
  static TextStyle Bold = TextStyle(
      fontWeight: FontWeight.w700,
      overflow: TextOverflow.ellipsis,
      fontFamily: _FONT_FAMILY);

  static TextStyle SemiBold = TextStyle(
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      fontFamily: _FONT_FAMILY);

  static TextStyle Medium = TextStyle(
      fontWeight: FontWeight.w500,
      overflow: TextOverflow.ellipsis,
      fontFamily: _FONT_FAMILY);

  static TextStyle Regular = TextStyle(
      fontWeight: FontWeight.w400,
      overflow: TextOverflow.ellipsis,
      fontFamily: _FONT_FAMILY);

  static TextStyle Light = TextStyle(
      fontWeight: FontWeight.w300,
      overflow: TextOverflow.ellipsis,
      fontFamily: _FONT_FAMILY);
}
