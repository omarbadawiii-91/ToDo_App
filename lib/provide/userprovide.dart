import 'package:flutter/material.dart';
import 'package:todo/models/usermodel.dart';

class Userprovide with ChangeNotifier{
  Usermodel ?usermodel;

  void userdata(Usermodel ? user){
    usermodel = user;
    notifyListeners();
  }
}