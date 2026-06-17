import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo/auth/login.dart';
import 'package:todo/custom_button.dart';
import 'package:todo/firebase/firebase_firestore.dart';
import 'package:todo/provide/userprovide.dart';
import 'package:todo/tabs/tasks/items/defalut_textfield.dart';

class RegisterScreen extends StatefulWidget {
    static const String registerScreenRoute = 'registerscreen';

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController name = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register',style: TextStyle(color: Colors.black),),
      ),
      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [DefalutTextfield(
              validator: (value) {
                if (value == null || value.isEmpty||value.trim().length<3) {
                  return 'Please enter your name';
                }
                return null;
              },
              hinttext: 'Name',
              controller: name,
            ),
          const  SizedBox(height: 32,),
        DefalutTextfield(
          hinttext: 'Email',
          controller: emailcontroller,
          validator: (value) {
              if (value == null || value.isEmpty||!value.contains('@')) {
                return 'Please enter your email';
              }
              if (!RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$').hasMatch(value)) {
                return 'Please enter a valid email address';
              }
              return null;
            },
        ),
          const SizedBox(height:32,),
        DefalutTextfield(
          hinttext: 'Password',
          controller: passwordcontroller,
          ispassword: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters long';
            }
            return null;
          },
        ),
      const  SizedBox(height: 32,),
        CustomButton(buttontext: "Register", onPressed: (){
            registr();
        }),
        TextButton(onPressed: (){
          Navigator.pushReplacementNamed(context,LoginScreen.loginScreenRoute);
        }, child: const Text('Already have an account? Login',))
         ], 
        ),
      )
      );
  }
  void registr() {
    if (formkey.currentState!.validate()) {
               FirebaseFunctions.register(emailcontroller.text, passwordcontroller.text, name.text).then((user) {
                log("User registered successfully: ${user?.email}");
                Provider.of<Userprovide>(context, listen: false).userdata(user);
                Navigator.pushReplacementNamed(context,LoginScreen.loginScreenRoute);
                statusHandling('Registration successful!', Colors.green);
               }).catchError((error) {
                if(error is FirebaseAuthException){
                  String errorMessage = 'An error occurred during registration.';
                  if (error.code == 'email-already-in-use') {
                    errorMessage = 'The email address is already in use by another account.';
                  } else if (error.code == 'weak-password') {
                    errorMessage = 'The password provided is too weak.';
                  }
                  statusHandling(errorMessage, Colors.red);
                } else {
                  statusHandling('An unexpected error occurred.', Colors.red);
                }
               });
              
            }
     
  }
  void statusHandling( String message , Color color, ){
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: color,
        textColor: Colors.white,
        fontSize: 16.0
    );
  }
}