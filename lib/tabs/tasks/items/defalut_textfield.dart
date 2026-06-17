import 'package:flutter/material.dart';

class DefalutTextfield extends StatefulWidget {
  const DefalutTextfield({super.key, required this.hinttext, required this.controller, this.maxline =1, this.validator, this.ispassword = false});
  final String hinttext;
  final TextEditingController controller;
  final int maxline;
  final String? Function(String?) ? validator;
  final bool ispassword ;

  @override
  State<DefalutTextfield> createState() => _DefalutTextfieldState();
}

class _DefalutTextfieldState extends State<DefalutTextfield> {
    bool obscureText = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      maxLines: widget.maxline,
      validator: widget.validator,
      obscureText: widget.ispassword ? obscureText : false,
      autovalidateMode: AutovalidateMode.onUserInteraction,
    
      decoration: InputDecoration(
        suffix:  widget.ispassword? IconButton(onPressed: (){
          setState(() {
            obscureText = !obscureText;
          });
        },
        icon:
        obscureText? const Icon(Icons.visibility_off):const Icon(Icons.visibility)):null,
        hintText: widget.hinttext,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}