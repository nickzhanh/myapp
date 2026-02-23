

import 'package:flutter/material.dart';
class Mybutton extends StatelessWidget {
  const Mybutton({super.key,required this.ButtonText,required this.onPressed});
  final String ButtonText;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 100,
    height: 40,
      child: MaterialButton(onPressed: onPressed, child: Text(ButtonText),color: Colors.amberAccent,elevation: 2,));
  }
}