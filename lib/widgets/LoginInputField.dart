import 'package:flutter/material.dart';

class LoginInputField extends StatelessWidget {
  const LoginInputField({
    super.key,
    required this.hint,
    required this.validator,
    this.controller,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.suffixIcon,
    this.suffixTooltip,
    this.onSuffixPressed,
    this.prefixIcon,
  });

  final String hint;
  final String? Function(String?) validator;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? suffixTooltip;
  final VoidCallback? onSuffixPressed;

  @override
  Widget build(BuildContext context) {
    final suffixIcon = this.suffixIcon;
    final prefixIcon = this.prefixIcon;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      obscureText: obscureText,
      decoration: _inputDecoration().copyWith(
        hintText: hint,
        prefixIcon: prefixIcon == null
            ? null
            : IconButton(
                onPressed: onSuffixPressed,
                tooltip: suffixTooltip,
                icon: prefixIcon,
              ),
        suffixIcon: suffixIcon == null
            ? null
            : IconButton(
                onPressed: onSuffixPressed,
                tooltip: suffixTooltip,
                icon: suffixIcon,
              ),
      ),
      validator: validator,
    );
  }

  InputDecoration _inputDecoration() {
    const borderColor = Color(0xFFE0DDED);
    return InputDecoration(
      hintStyle: const TextStyle(color: Color(0xFF858099), fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF5542BE), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFCB4545)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFCB4545), width: 1.5),
      ),
    );
  }
}
