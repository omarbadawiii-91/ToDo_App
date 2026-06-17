import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/appcolors/appcolors.dart';
import 'package:todo/custom_button.dart';
import 'package:todo/firebase/firebase_firestore.dart';
import 'package:todo/provide/provide.dart';
import 'package:todo/provide/userprovide.dart';
import 'package:todo/tabs/tasks/items/defalut_textfield.dart';
import 'package:todo/models/taskmodel.dart';

class Addtaskbottomsheet extends StatefulWidget {
  const Addtaskbottomsheet({super.key});

  @override
  State<Addtaskbottomsheet> createState() => _AddtaskbottomsheetState();
}

class _AddtaskbottomsheetState extends State<Addtaskbottomsheet> {
    TextEditingController titlecontroller = TextEditingController();
    TextEditingController descriptioncontroller = TextEditingController();
     DateTime selecteddate = DateTime.now();
      final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Form(
      key: formkey,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
                Text('Add New Task', style: theme.textTheme.titleMedium),
                SizedBox(height: 12,),
                DefalutTextfield(hinttext: 'Task Title', controller: titlecontroller, validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a task title';
                  }
                  return null;
                }),
                SizedBox(height: 18,),
                DefalutTextfield(hinttext: 'Task Description', controller: descriptioncontroller, maxline: 5,validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a task description';
                  }
                  return null;
                },),
                SizedBox(height: 18,),
                Text('Select Date', style: theme.textTheme.titleSmall!.copyWith(color: const Color.fromARGB(255, 39, 39, 39),fontSize: 16)),
                SizedBox(height: 12,),
                GestureDetector
                (
                  onTap: () async{
                  DateTime? date = await showDatePicker(context: context,
                  initialDate: selecteddate,
                   firstDate: DateTime.now(),
                   lastDate: DateTime.now().add(const Duration(days: 365)),
                   );
                     if(date != null){
                       selecteddate = date;
                      setState(() {
                      });
                     }
                  },
                  child: Text(selecteddate.toString().split(' ')[0], style: theme.textTheme.titleMedium!.copyWith(color: Appcolors.black,fontWeight: FontWeight.bold,fontSize: 20)),),
                  SizedBox(height: 18,),
                CustomButton(buttontext: 'Add Task', onPressed: (){
                  if(formkey.currentState!.validate()){
                    addtask();
                  }
                },),
                SizedBox(height: 18,),
            ],
          ),
        ),
      ),
    );
  }
 void  addtask(){
  final userid= Provider.of<Userprovide>(context, listen: false).usermodel!.id;
  FirebaseFunctions.addTaskFirestore(
    Taskmodel(
      title: titlecontroller.text,
      description: descriptioncontroller.text,
      date: selecteddate,
      isdone: false,
    ), userid!
  ).then((_) {
    Provider.of<TasksProvider>(context, listen: false).getTasks(userid);
    Navigator.pop(context);
  
  },)
  .catchError((error) => log(error.toString()));
 }
}