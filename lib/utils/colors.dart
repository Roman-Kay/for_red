import 'package:flutter/material.dart';

abstract class AppColors {
  // basics
  static const whiteColor = Color(0xFFFFFFFF);
  static const blackColor = Color(0xFF000000);
  static const transperentColor = Color(0x00000000);

  // background
  static const backgroundColor = Color(0xFFEDEFF1);

  // grey
  static const grey50Color = Color(0xFF505C71);

  static const greyE3Color = Color(0xFFE3E8EE);
  static const greyF0Color = Color(0xFFF0F2F6);
  static const greyA4Color = Color(0xFFA4ACB9);
  static const greyD8Color = Color(0xFFDBDEE3);
  static const grey3CColor = Color(0xFF3C3C43);
  static const grey00Color = Color(0xFF000A14);

  // blue
  static const blueColor = Color(0xFF30B0FF);
  // green
  static const greenColor = Color(0xFF64FFC4);

  // red
  static const redE7Color = Color(0xFFE70017);
  static const redDDColor = Color(0xFFDD3C3C);

  // gradients
  static const blueGradient = LinearGradient(colors: [Color(0xFF00A7FA), Color(0xFF28CFFF)]);
}
