import 'package:flutter/material.dart';

class AppPadding {
  AppPadding._();
  //this is for all sides
  static const EdgeInsets p4 = EdgeInsets.all(4);
  static const EdgeInsets p6 = EdgeInsets.all(6);
  static const EdgeInsets p8 = EdgeInsets.all(8);
  static const EdgeInsets p10 = EdgeInsets.all(10);
  static const EdgeInsets p12 = EdgeInsets.all(12);
  static const EdgeInsets p14 = EdgeInsets.all(14);
  static const EdgeInsets p16 = EdgeInsets.all(16);
  static const EdgeInsets p20 = EdgeInsets.all(20);
  static const EdgeInsets p24 = EdgeInsets.all(24);
  static const EdgeInsets p28 = EdgeInsets.all(28);
  static const EdgeInsets p32 = EdgeInsets.all(32);
  //this is for horizontal
  static const EdgeInsets h4 = EdgeInsets.symmetric(horizontal: 4);
  static const EdgeInsets h8 = EdgeInsets.symmetric(horizontal: 8);
  static const EdgeInsets h12 = EdgeInsets.symmetric(horizontal: 12);
  static const EdgeInsets h16 = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets h20 = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets h24 = EdgeInsets.symmetric(horizontal: 24);
  static const EdgeInsets h32 = EdgeInsets.symmetric(horizontal: 32);
  //this is for vertical
  static const EdgeInsets v4 = EdgeInsets.symmetric(vertical: 4);
  static const EdgeInsets v8 = EdgeInsets.symmetric(vertical: 8);
  static const EdgeInsets v12 = EdgeInsets.symmetric(vertical: 12);
  static const EdgeInsets v16 = EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets v20 = EdgeInsets.symmetric(vertical: 20);
  static const EdgeInsets v24 = EdgeInsets.symmetric(vertical: 24);
  static const EdgeInsets v32 = EdgeInsets.symmetric(vertical: 32);
  //this is screen padding
  static const EdgeInsets screenSmall = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 16,
  );
  static const EdgeInsets screenMedium = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 20,
  );
  static const EdgeInsets screenLarge = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 24,
  );
  //this is button padding
  static const EdgeInsets buttonSmall = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 10,
  );
  static const EdgeInsets buttonMedium = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 14,
  );
  static const EdgeInsets buttonLarge = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 18,
  );
  //this is input field padding
  static const EdgeInsets inputSmall = EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 12,
  );
  static const EdgeInsets inputMedium = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 16,
  );
  static const EdgeInsets inputLarge = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 18,
  );
  //this is card and container padding
  static const EdgeInsets cardSmall = EdgeInsets.all(12);
  static const EdgeInsets cardMedium = EdgeInsets.all(16);
  static const EdgeInsets cardLarge = EdgeInsets.all(24);
}
