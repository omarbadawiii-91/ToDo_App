import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/appcolors/appcolors.dart';
import 'package:todo/auth/login.dart';
import 'package:todo/firebase/firebase_firestore.dart';
import 'package:todo/provide/provide.dart';
import 'package:todo/provide/themeprovide.dart';
import 'package:todo/provide/userprovide.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
   final themeProvider = Provider.of<Themeprovide>(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 500,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ThemeMode.light == themeProvider.themeMode ? Appcolors.primaryColor : Appcolors.backgroundLightColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text('Dark Mode'),
                trailing: Switch(activeTrackColor: Appcolors.primaryColor, value: themeProvider.themeMode == ThemeMode.dark, onChanged: (value){
                  themeProvider.changeTheme(value ? ThemeMode.dark : ThemeMode.light);
                }),
              ),
            
               ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Log Out'),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  onPressed: (){
                    FirebaseFunctions.signOut();
                    Provider.of<Userprovide>(context, listen: false).usermodel = null;
                    Provider.of<TasksProvider>(context, listen: false).tasks.clear();
                    Navigator.pushReplacementNamed(context, LoginScreen.loginScreenRoute);
                  }, child: const Text('Log Out', style: TextStyle(color: Colors.white),)),
              ),
              ListTile(
                leading: const Icon(Icons.language_outlined),
                title: const Text('Language'),
                trailing: DropdownButton<String>(
                value: themeProvider.language,
                  items: [
                    DropdownMenuItem( value: "ar" , child: const Text('العربيه')),
                    DropdownMenuItem( value: "en", child: const Text('English')),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    themeProvider.changeLanguage(value);
                  },
                  dropdownColor: ThemeMode.light == themeProvider.themeMode ? Appcolors.primaryColor : Appcolors.backgroundLightColor,
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}