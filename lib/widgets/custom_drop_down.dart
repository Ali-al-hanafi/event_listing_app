import 'package:flutter/material.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    this.dropDownItems = const [
      DropdownMenuItem(value: "Male", child: Text("Male")),
      DropdownMenuItem(value: "Female", child: Text("Female")),
      DropdownMenuItem(value: "Custom", child: Text("Custom")),
    ],
    required this.onChanged,
    this.labelText = "Gender",
    this.borderRadius = 20,
    this.initialValue,
    this.validator,
  });
  final List<DropdownMenuItem<String>> dropDownItems;
  final void Function(String?)? onChanged;
  final String labelText;
  final String? initialValue;
  final double borderRadius;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: labelText,
        filled: false,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blueGrey),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepPurple),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black45),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        labelStyle: TextStyle(color: Colors.black),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      ),
      initialValue: initialValue, // default selected value
      items: dropDownItems,
      onChanged: onChanged,
      validator: validator,
    );
  }
}
