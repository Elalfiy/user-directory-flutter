import 'package:flutter/material.dart';

class Cutsomtextfiled extends StatelessWidget {
  final String label;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  const Cutsomtextfiled({
    super.key,
    required this.label,
    required this.icon,
    this.validator,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(

      validator: validator,
      controller: controller,

      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        )
      ),
    );
  }
}
