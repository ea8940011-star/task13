import 'package:flutter/material.dart';
import 'package:green_mart/core/style/Colors.dart';

abstract class TextStyles {
  static const TextStyle headline = TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle title = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle body = TextStyle(fontSize: 16);
  static const TextStyle caption1 = TextStyle(fontSize: 14);
  static const TextStyle caption2 = TextStyle(
    fontSize: 12,
    color: AppColors.grayColor,
  );
}
