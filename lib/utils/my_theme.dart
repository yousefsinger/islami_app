import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_styles.dart';

import 'colors_app.dart';

class MyTheme{
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blackColor,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.primaryDark
      ),
      iconTheme: IconThemeData(
        color: AppColors.primaryDark
      )
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: AppColors.blackColor,
      showSelectedLabels: true,
      selectedLabelStyle: AppStyle.bold12White

    ),
  );

}