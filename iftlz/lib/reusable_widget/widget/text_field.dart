import 'package:flutter/material.dart';

Widget usableTextField({
  required TextEditingController controller,
  required String hintText,
  required IconData icon,
  bool obscureText = false,
  bool isReadOnly = false,
  Color fieldColor = const Color.fromRGBO(255, 255, 255, 0.15),
  double width = double.infinity,
  double height = 60,
}) {
  return SizedBox(
    width: width,
    height: height,
    child: TextField(
      controller: controller,
      obscureText: obscureText,
      enableSuggestions: !obscureText,
      autocorrect: !obscureText,
      readOnly: isReadOnly,
      cursorColor: Colors.white,
      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
          color: Colors.white70,
        ),

        labelText: hintText,
        labelStyle: TextStyle(
          color: Colors.white70,
          fontSize: height * 0.3,
        ),

        filled: true,
        fillColor: fieldColor,
        floatingLabelBehavior: FloatingLabelBehavior.never,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(width: 2, color: Colors.white24),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(width: 2, color: Colors.white24),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(width: 2, color: Colors.white),
        ),

        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      ),

      keyboardType: obscureText
          ? TextInputType.visiblePassword
          : TextInputType.emailAddress,
    ),
  );
}

