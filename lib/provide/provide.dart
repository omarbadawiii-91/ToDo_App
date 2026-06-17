import 'package:flutter/material.dart';
import 'package:todo/firebase/firebase_firestore.dart';
import 'package:todo/models/taskmodel.dart';

class TasksProvider extends ChangeNotifier{

  List<Taskmodel> tasks = [];
  DateTime selecteddate = DateTime.now();
  Future <void> getTasks(String userid)async{
  List<Taskmodel> task = await FirebaseFunctions.getTasks(userid);
  tasks = task.where((element) => element.date.day == selecteddate.day 
  && element.date.month == selecteddate.month
  && element.date.year == selecteddate.year
  ).toList();

    notifyListeners();
  }

  void changeSelectedDate(DateTime date){
    selecteddate = date;
    notifyListeners();
  } 

}