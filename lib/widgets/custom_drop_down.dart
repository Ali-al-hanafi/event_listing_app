import 'package:flutter/material.dart';

class CustomDropDown<T> extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.dropDownItems,
    required this.onChanged,
    this.labelText = "Gender",
    this.borderRadius = 20,
    this.initialValue,
    this.validator,
  });
  final List<DropdownMenuItem<T>> dropDownItems;
  final void Function(T?) onChanged;
  final String labelText;
  final T? initialValue;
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
      initialValue: '${initialValue ?? dropDownItems.first.value}',
      items: dropDownItems.map((item) {
        return DropdownMenuItem<String>(
          value: '${item.value}',
          child: item.child,
        );
      }).toList(),
      onChanged: (value) {
        final selectedValue = dropDownItems
            .firstWhere((item) => '${item.value}' == value)
            .value;
        onChanged.call(selectedValue);
      },
      validator: validator,
    );
  }
}
