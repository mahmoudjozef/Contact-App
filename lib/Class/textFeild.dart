import 'package:flutter/material.dart';
import 'Colors.dart';

class CustomTextField extends StatelessWidget {
   String labelText;
   Function(String) onChanged;
   CustomTextField({
    super.key,
    required this.labelText,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) {

    return TextField(
      onChanged: onChanged,
      style: TextStyle(color: ColorApp.goldColor),
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: ColorApp.goldColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ColorApp.goldColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ColorApp.goldColor, width: 2),
        ),
      ),
    );
  }
}
