
import 'package:flutter/material.dart';

class BuildTextField extends StatelessWidget {
  const BuildTextField({
    super.key,
    required this.width,
    required this.controller,
    required this.tertiary,
    required this.hintText,
    required this.obscure,
    required this.icon,
    required this.label,
    required this.keyboard,
  });

  final double width;
  final String hintText;
  final TextEditingController controller;
  final bool obscure;
  final IconData icon;
  final String label;
  final TextInputType keyboard;
  final Color tertiary;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width * 0.9,
        child: TextField(
          controller: controller,
          obscureText: obscure ? true : false,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          keyboardType: keyboard,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.blueAccent),

            // 👇 White border when NOT focused
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.white, width: 1.5),
            ),

            // 👇 Tertiary border when focused
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2),
            ),

            labelText: label,
            labelStyle: TextStyle(fontSize: 15, color: Colors.white),
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
