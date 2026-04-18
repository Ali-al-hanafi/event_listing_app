import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  const InputField({
    super.key,
    this.labelText = 'Input Field',
    this.initialValue,
    this.enabled = true,
    this.controller,
    this.onChanged,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.labelTextColor = Colors.white70,
    this.inputTextColor = Colors.white,
    this.borderColor = Colors.white70,
    this.errorBorderColor = Colors.red,
    this.focusedBorderColor = Colors.deepPurple,
    this.disabledBorderColor = Colors.grey,
    this.enabledBorderColor = Colors.black54,
    this.fillColor = Colors.white12,
    this.filled = true,
    this.obscureText = false,

    this.maxLines,
    this.minLines,
    this.spellCheckConfiguration,
  });

  final String labelText;
  final String? initialValue;
  final int? maxLines;
  final int? minLines;
  final bool enabled;
  final bool filled;
  final bool obscureText;

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Color? labelTextColor;
  final Color? inputTextColor;
  final Color? borderColor;
  final Color? disabledBorderColor;
  final Color? errorBorderColor;
  final Color? focusedBorderColor;
  final Color? enabledBorderColor;
  final Color? fillColor;
  final SpellCheckConfiguration? spellCheckConfiguration;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double inputFieldWidth = size.width * 0.8;
    final bool isMultiline = (maxLines ?? 1) > 1;
    return SizedBox(
      width: inputFieldWidth,
      child: TextFormField(
        initialValue: initialValue,
        spellCheckConfiguration: spellCheckConfiguration,

        controller: controller,
        onChanged: onChanged,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        validator: validator,
        keyboardType: keyboardType,
        obscureText: obscureText && !isMultiline,
        style: TextStyle(color: inputTextColor),
        autovalidateMode: AutovalidateMode.onUnfocus,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(color: labelTextColor),
          enabled: enabled,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: borderColor!),
            borderRadius: BorderRadius.all(Radius.circular(50.0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: enabledBorderColor!),
            borderRadius: BorderRadius.circular(20.0),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: disabledBorderColor!),
            borderRadius: BorderRadius.all(Radius.circular(20.0)),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: errorBorderColor!),
            borderRadius: BorderRadius.all(Radius.circular(20.0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: focusedBorderColor!, width: 2),
            borderRadius: BorderRadius.all(Radius.circular(20.0)),
          ),
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.all(15.0),
          fillColor: filled ? fillColor : null,
          filled: filled,
          alignLabelWithHint: isMultiline,
        ),
        maxLines: obscureText ? 1 : maxLines,
        minLines: obscureText ? 1 : minLines,
      ),
    );
  }
}
