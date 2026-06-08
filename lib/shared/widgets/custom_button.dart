import 'package:flutter/material.dart';
import 'package:pantau_anak/core/themes/app_colors.dart';

enum ButtonVariant { primary, secondary, danger, success }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool loading;
  final ButtonVariant variant;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.loading = false,
    this.variant = ButtonVariant.primary,
  });

  Color get backgroundColor {
    switch (variant) {
      case ButtonVariant.primary:
        return AppColors.primary;

      case ButtonVariant.secondary:
        return Colors.white;

      case ButtonVariant.danger:
        return Colors.red;

      case ButtonVariant.success:
        return Colors.green;
    }
  }

  Color get foregroundColor {
    switch (variant) {
      case ButtonVariant.primary:
        return Colors.white;

      case ButtonVariant.secondary:
        return AppColors.primary;

      case ButtonVariant.danger:
        return Colors.white;

      case ButtonVariant.success:
        return Colors.white;
    }
  }

  BorderSide? get borderSide {
    switch (variant) {
      case ButtonVariant.secondary:
        return BorderSide(color: AppColors.primary, width: 1.5);

      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,

        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,

          side: borderSide,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),

        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(),
              )
            : Text(text),
      ),
    );
  }
}
