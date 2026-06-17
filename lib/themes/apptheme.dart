import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:todo/appcolors/appcolors.dart';

class Apptheme {
  ThemeData themelight = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Appcolors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Appcolors.primaryColor,
      ),
    ),
    scaffoldBackgroundColor: Appcolors.backgroundLightColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedIconTheme:  IconThemeData(color: Appcolors.primaryColor),
      unselectedIconTheme: IconThemeData(color: const Color.fromARGB(255, 156, 156, 158)),
      showUnselectedLabels: false,
      selectedLabelStyle: TextStyle(color: Appcolors.black),
      showSelectedLabels: true
    ),
    
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Appcolors.primaryColor,
      foregroundColor: Colors.white,
      shape: CircleBorder(side: BorderSide(color: Appcolors.white, width: 4)),
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        color: Appcolors.white,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      titleSmall: TextStyle(
        color: Appcolors.white,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.primaryColor,
      ),  
    ),
   
  );
   
  ThemeData themedark = ThemeData(
   appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Appcolors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Appcolors.primaryColor,
      ),
    ),
    scaffoldBackgroundColor: Appcolors.backgroundDarkColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Appcolors.buttonnavbarDarkmode,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedIconTheme:  IconThemeData(color: Appcolors.primaryColor),
      unselectedIconTheme: IconThemeData(color: const Color.fromARGB(255, 156, 156, 158)),
      showUnselectedLabels: false,
      selectedLabelStyle: TextStyle(color: Appcolors.white),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Appcolors.primaryColor,
      foregroundColor: Colors.white,
      shape: CircleBorder(side: BorderSide(color: Appcolors.buttonnavbarDarkmode, width: 4)),
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        color: Appcolors.black,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      titleSmall: TextStyle(
        color: Appcolors.black,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.primaryColor,
      ),  
    ),
  );

}