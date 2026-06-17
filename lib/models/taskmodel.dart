import 'package:cloud_firestore/cloud_firestore.dart';

class Taskmodel{
  String id;
  String title;
  String description;
  DateTime date;
  bool isdone;
  Taskmodel({required this.title,required this.description,required this.date, this.isdone=false,this.id=''});

 Taskmodel.fromJson(Map<String , dynamic> json):this(
  id: json['id'],
  title: json['title'],
  description: json['description'],
  date: (json['date'] as Timestamp).toDate(),
  isdone: json['isdone']
 );

 Map<String,dynamic> toJson(){
   return{
     'id':id,
     'title':title,
     'description':description,
     'date':Timestamp.fromDate(date),
     'isdone':isdone,
   };

 }

}

