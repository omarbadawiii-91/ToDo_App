import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:todo/appcolors/appcolors.dart';
import 'package:todo/firebase/firebase_firestore.dart';
import 'package:todo/provide/provide.dart';
import 'package:todo/provide/userprovide.dart';
import 'package:todo/models/taskmodel.dart';

class CardofTasks extends StatelessWidget {
  const CardofTasks({
    super.key,
    required this.taskselement
  });
 final Taskmodel taskselement ;
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    TasksProvider tasksProvider = Provider.of<TasksProvider>(context, listen: false);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Slidable(
        key: const ValueKey(0),
        startActionPane: ActionPane(
       motion: const ScrollMotion(),
       extentRatio: 0.25,
      children:  [
        SlidableAction(
          onPressed: (context) {
             final userid= Provider.of<Userprovide>(context, listen: false).usermodel!.id;
              FirebaseFunctions.deleteTask(taskselement.id,userid!).then((_) {
                tasksProvider.getTasks(userid);
  },)
  .catchError((error) => log(error.toString()));
            
          },
          backgroundColor: Color(0xFFFE4A49),
          foregroundColor: Colors.white,
          icon: Icons.delete,
          label: 'Delete',
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
        ),
      ],
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                 Container(
                margin: const EdgeInsets.only(right: 20),
                width: 4,
                height: 60,
                decoration: BoxDecoration(
                  color: Appcolors.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(taskselement.title,style: theme.textTheme.titleMedium!.copyWith(fontSize: 18,color: Appcolors.primaryColor),),
                  Text(taskselement.description,style: theme.textTheme.titleSmall!.copyWith(color: Appcolors.black),),
                ],
              ),
              ],),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Appcolors.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: (){},
                child: const Icon(Icons.check,size: 34,fontWeight: FontWeight.bold),)
            ],
          ),
        ),
      ),
    );
  }
}