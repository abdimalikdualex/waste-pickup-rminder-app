import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  const InputField({super.key, required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(controller: controller, decoration: InputDecoration(labelText: label));
  }
}
