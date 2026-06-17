import 'package:flutter/material.dart';
import 'package:todo/tabs/settings/settings.dart';
import 'package:todo/tabs/tasks/addtaskbottomsheet.dart';
import 'package:todo/tabs/tasks/task_screen.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  static const String homepageRoute = 'Homepage';

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Widget> pages = [
    const Tasks(),
    const Settings(),
  ];
  int currentindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        elevation: 0,
        padding: EdgeInsets.zero,
        notchMargin: 12,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        color: Colors.white,
        child: BottomNavigationBar(
          currentIndex: currentindex,
          onTap: (index) {
            setState(() {
              currentindex = index;
            });
          },
          items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list,size: 34,), label: 'Tasks',),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined,size: 34,), label: 'Settings'),
         ]
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         showModalBottomSheet(context: context, builder: (context){
          return Addtaskbottomsheet();
         });
        },
        child: const Icon(Icons.add,size: 34,),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: pages[currentindex],
    );
  }
}