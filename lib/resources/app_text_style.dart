import 'package:flutter/material.dart';
import 'package:sqlite_g3/resources/app_color.dart';

class AppTextStyle {
  AppTextStyle._();

  static const TextStyle whiteColorSemiBold30 = TextStyle(
    color: AppColor.whiteColor,
    fontSize: 30,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle whiteColorRegular24 = TextStyle(
    color: AppColor.whiteColor,
    fontSize: 24,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle whiteColorRegular16 = TextStyle(
    color: AppColor.whiteColor,
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );
}