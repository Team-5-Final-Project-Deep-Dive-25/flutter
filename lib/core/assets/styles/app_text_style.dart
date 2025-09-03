import 'dart:ui';
import 'package:flutter/material.dart';

abstract class AppTextStyle {
  static const TextStyle title = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );

  static TextStyle subtitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
}