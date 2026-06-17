import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.buttontext,required this.onPressed});
final String buttontext;
final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(255, 50)
      ),
      onPressed: onPressed,
      child:  Text(buttontext,style: theme.textTheme.titleMedium!.copyWith(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),)
    );
  }
}