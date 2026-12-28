import 'package:bloc_api/ui/theme/app_theme.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomField extends StatelessWidget {
  final bool isBottomSpace;
  final String hint;
  final String? label;
  final String? error;
  final String? suffixText;
  final bool? labelOut;
  final bool readOnly;
  final bool obscureText;
  final int? maxLines;
  final Color? fillColor;
  final TextStyle? style;
  final Iterable<String>? autofillHints;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextCapitalization textCapitalization;

  final GestureTapCallback? onTap;
  final ValueChanged<String>? onChanged;

  const CustomField({
    super.key,
    required this.hint,
    this.label,
    this.controller,
    this.readOnly = false,
    this.obscureText = false,
    this.inputFormatters,
    this.autofillHints,
    this.keyboardType,
    this.onChanged,
    this.suffixIcon,
    this.maxLines = 1,
    this.error,
    this.onTap,
    this.textCapitalization = TextCapitalization.none,
    this.labelOut = true,
    this.prefixIcon,
    this.suffixText,
    this.style,
    this.fillColor,
    this.isBottomSpace = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveError = (error != null && error!.isNotEmpty) ? error : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          obscureText: obscureText,
          autofillHints: autofillHints,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLines: maxLines,
          textCapitalization: textCapitalization,
          style: style ??
              const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
            ),
            hintText: hint,
            hintStyle: const TextStyle(
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w400,
            ),
            errorText: effectiveError,
            filled: true,
            fillColor: fillColor ?? AppTheme.surface,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  const BorderSide(color: AppTheme.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppTheme.error, width: 1.5),
            ),
            suffixText: suffixText,
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
          ),
          onTap: onTap,
          onChanged: onChanged,
          onSaved: (newValue) {},
        ),
        if (isBottomSpace) const SizedBox(height: 16),
      ],
    );
  }
}
