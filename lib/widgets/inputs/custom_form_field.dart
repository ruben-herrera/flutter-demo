import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final String? label;
  final String? hint;
  final bool obscureText;
  final String? errorMessage;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final Icon? prefixIcon;

  const CustomFormField({
    super.key,
    this.obscureText = false,
    this.label,
    this.hint,
    this.errorMessage,
    this.onChanged,
    this.validator,
    this.prefixIcon
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      //borderSide: BorderSide(color: colors.primary),
      borderRadius: BorderRadius.circular(20),
    );
    return TextFormField(
      obscureText: obscureText,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colors.primary),
        ),
        errorBorder: border.copyWith(
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(color: colors.error),
        ),
        isDense: true,
        label: label != null ? Text(label!) : null,
        hintText: hint,
        prefixIcon: prefixIcon,
        errorText: errorMessage,
        focusColor: colors.primary,
      ),
    );
  }
}
