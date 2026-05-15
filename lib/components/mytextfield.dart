import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String textHint;
  final IconData icon;
  final TextEditingController controller; 
   
  const MyTextField({
    super.key,
    required this.textHint,
    required this.icon,
    required this.controller, 
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextField(
        controller: controller, 
        decoration: InputDecoration(
          hintText: textHint,
          filled: true,
          fillColor: Colors.grey.withOpacity(0.25),
          prefixIcon: Icon(icon),
        ),
        style: const TextStyle(
          color: Colors.grey,
        ),
      ),
    );
  }
}
