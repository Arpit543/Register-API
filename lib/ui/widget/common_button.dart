import 'package:bloc_api/ui/theme/app_theme.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class CustomBtn extends StatelessWidget {
  final String name;
  final bool loading;
  final Color? btnColor;
  final Color? textColor;
  final Color? borderColor;
  final VoidCallback onTap;

  const CustomBtn({
    super.key,
    required this.name,
    this.loading = false,
    required this.onTap,
    this.btnColor,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = btnColor ?? AppTheme.primary;
    final fgColor = textColor ?? Colors.white;

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: loading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          disabledBackgroundColor: bgColor.withValues(alpha: 0.7),
          foregroundColor: fgColor,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: borderColor != null
                ? BorderSide(color: borderColor!)
                : BorderSide.none,
          ),
        ),
        child: loading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: fgColor,
                ),
              )
            : Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: fgColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
      ),
    );
  }
}
