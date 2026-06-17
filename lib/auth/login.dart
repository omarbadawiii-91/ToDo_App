import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo/auth/register.dart';
import 'package:todo/custom_button.dart';
import 'package:todo/firebase/firebase_firestore.dart';
import 'package:todo/provide/userprovide.dart';
import 'package:todo/tabs/tasks/items/defalut_textfield.dart';
import 'package:todo/homepage.dart';

class LoginScreen extends StatefulWidget {
    static const String loginScreenRoute = 'LoginScreen';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController name = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login',style: TextStyle(color: Colors.black),),
      ),
      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
        CustomButton(buttontext: "Login", onPressed: (){
            login();
        }),
        TextButton(onPressed: (){
          Navigator.pushReplacementNamed(context, RegisterScreen.registerScreenRoute);
        }, child: const Text("Don't have an account? Register",))
         ], 
        ),
      )
      );
  }
   void login() {
    if (formkey.currentState!.validate()) {
      FirebaseFunctions.login(emailcontroller.text, passwordcontroller.text).then((value) {
        Provider.of<Userprovide>(context, listen: false).userdata(value);
         Navigator.pushReplacementNamed(context, Homepage.homepageRoute);
        statusHandling('Login successful', Colors.green);
      }).
      catchError((error) {
        if(error is FirebaseAuthException){
          String errorMessage = 'An error occurred during login.';
          if (error.code == 'user-not-found') {
            errorMessage = 'No user found for that email.';
          } else if (error.code == 'wrong-password') {
            errorMessage = 'Wrong password provided for that user.';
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