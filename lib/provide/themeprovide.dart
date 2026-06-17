import 'package:flutter/material.dart';

class Themeprovide extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  String language = "en";
  void changeTheme( ThemeMode mode){ 
    themeMode = mode;
    notifyListeners();
  }
  void changeLanguage(String seletedlanguage){
    language = seletedlanguage;
    notifyListeners();
  }
  }