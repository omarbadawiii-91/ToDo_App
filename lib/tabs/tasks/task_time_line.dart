import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/appcolors/appcolors.dart';
import 'package:todo/provide/provide.dart';
import 'package:todo/provide/themeprovide.dart';
import 'package:todo/provide/userprovide.dart';

class TaskTimeLine extends StatefulWidget {
  const TaskTimeLine({
    super.key,
    required this.tasksProvider,
  });

  final TasksProvider tasksProvider;

  @override
  State<TaskTimeLine> createState() => _TaskTimeLineState();
}

class _TaskTimeLineState extends State<TaskTimeLine> {
  bool shouldgettasks = true;
  @override
  Widget build(BuildContext context) {
      if(shouldgettasks){
        Provider.of<TasksProvider>(context, listen: false).getTasks(Provider.of<Userprovide>(context, listen: false).usermodel!.id!);
        shouldgettasks = false;
      }
      Themeprovide themeProvider = Provider.of<Themeprovide>(context);

    return EasyInfiniteDateTimeLine(
      dayProps: EasyDayProps(
        height: 100,
        width: 80,
        dayStructure: DayStructure.dayNumDayStr,
activeDayStyle: themeProvider.themeMode == ThemeMode.light ? DayStyle(
  decoration: BoxDecoration(
    color: Appcolors.primaryColor,
    borderRadius: BorderRadius.circular(10)
  ),
  dayNumStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
  dayStrStyle: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
): 
DayStyle(
  decoration: BoxDecoration(
    color: Appcolors.white,
    borderRadius: BorderRadius.circular(10)
  ),
  dayNumStyle: TextStyle(color: Appcolors.black, fontSize: 20, fontWeight: FontWeight.bold),
  dayStrStyle: TextStyle(color: Appcolors.black, fontSize: 14, fontWeight: FontWeight.bold),
),
inactiveDayStyle: themeProvider.themeMode == ThemeMode.light ? DayStyle(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10)
  ),
  dayNumStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
  dayStrStyle: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
) : DayStyle(
  decoration: BoxDecoration(
    color: Appcolors.carddarkmode,
    borderRadius: BorderRadius.circular(10)
  ),
  dayNumStyle: TextStyle(color: Appcolors.white, fontSize: 20, fontWeight: FontWeight.bold),
  dayStrStyle: TextStyle(color: Appcolors.white, fontSize: 14, fontWeight: FontWeight.bold),
)
      ),
    firstDate: DateTime.now().subtract(const Duration(days: 365)),
    lastDate: DateTime.now().add(const Duration(days: 365)),
    focusDate: widget.tasksProvider.selecteddate,
    onDateChange: (date){ 
      
      widget.tasksProvider.changeSelectedDate(date)
    ; widget.tasksProvider.getTasks(Provider.of<Userprovide>(context, listen: false).usermodel!.id!);},
    showTimelineHeader: false,
    activeColor: Appcolors.primaryColor,
          );
  }
}