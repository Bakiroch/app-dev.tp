import 'package:flutter/material.dart';

class MyTextButton extends StatelessWidget {
  final String buttonLabel;
  final VoidCallback onPressed;

  const MyTextButton({
    super.key,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        buttonLabel,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
class MyElevatedButton extends StatelessWidget {
  final String buttonLabel;
  final VoidCallback onPressed;

  const MyElevatedButton({
    super.key,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      width: double.infinity,
      child: ElevatedButton(onPressed: onPressed,
       style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.blueAccent,
        side: BorderSide(),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)
        ),
        padding: EdgeInsets.all(5),
        textStyle: TextStyle(),
       ),
       child: Text(buttonLabel,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
       ),
    );
  }
}
