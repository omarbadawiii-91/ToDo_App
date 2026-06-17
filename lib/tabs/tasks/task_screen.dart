import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/appcolors/appcolors.dart';
import 'package:todo/l10n/app_localizations.dart';
import 'package:todo/provide/provide.dart';
import 'package:todo/tabs/tasks/items/card_of_task.dart';
import 'package:todo/tabs/tasks/task_time_line.dart';


class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  @override
  Widget build(BuildContext context) {
     TasksProvider tasksProvider = Provider.of<TasksProvider>(context);
       double? hight = MediaQuery.of(context).size.height ;
    return 
        Column(
          children: [
            Stack(
      children: [
        Container(
          height: hight*0.20,
          width: double.infinity,
          color: Appcolors.primaryColor,
          child: Padding(
            padding: const EdgeInsets.only(left: 20,top: 80),
            child: Text(AppLocalizations.of(context)!.todo,style: Theme.of(context).textTheme.titleMedium!.copyWith(fontSize: 28,),),
          ),
        ),

         Padding(
          padding: EdgeInsets.only(top: hight*0.16),
          child: TaskTimeLine(tasksProvider: tasksProvider)),
          ],),
          Expanded(
            child: ListView.builder(
              itemCount: tasksProvider.tasks.length,
              itemBuilder: (context, index) {
                return CardofTasks(taskselement: tasksProvider.tasks[index],);
              },
            ),
          )
      
  ]  );
  }
}



