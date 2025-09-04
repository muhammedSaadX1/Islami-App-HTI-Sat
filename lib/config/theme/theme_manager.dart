import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';

class ThemeManager{
  static final ThemeData light = ThemeData(
    appBarTheme: AppBarTheme(
      color: ColorsManager.black,
      foregroundColor: ColorsManager.gold,
      centerTitle: true,
      titleTextStyle: TextStyle(color: ColorsManager.gold, fontSize: 18, fontWeight: FontWeight.bold)
    ),
      scaffoldBackgroundColor: ColorsManager.black,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: ColorsManager.gold,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorsManager.white,
          unselectedItemColor: ColorsManager.black
      ),
      inputDecorationTheme: InputDecorationTheme(

        prefixIconColor: ColorsManager.gold,
labelStyle: TextStyle(
  color: ColorsManager.ofWhite,
  fontSize: 14,

),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: ColorsManager.gold, width: 1)
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: ColorsManager.gold, width: 1)
        ),
      )
  );

}