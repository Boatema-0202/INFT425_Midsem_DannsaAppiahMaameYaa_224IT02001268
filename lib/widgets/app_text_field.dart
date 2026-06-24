import 'package:flutter/material.dart';

/// A thin wrapper around [TextField] that standardises the decoration used
/// throughout the app (label + optional keyboard type + optional obscuring).
///
/// Avoids copy-pasting the same [InputDecoration] boilerplate across screens.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(labelText: label),
    );
  }
}
