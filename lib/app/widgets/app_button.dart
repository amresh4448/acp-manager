import 'package:acp_manager/app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppButton extends StatelessWidget {
  final double width;
  final double height;
  final VoidCallback onPressed;
  final IconData? buttonIcon;
  final String? text;
  final double iconSize;
  final Gradient gradient;
  final Color textColor;
  final double textSized;
  final bool isLoading;
  final Color? iconColor;

  const AppButton({
    super.key,
    required this.onPressed,
    this.width = double.infinity,
    this.height = 50,
    this.buttonIcon,
    this.text,
    this.iconSize = 22,
    this.textSized = 20,
    this.iconColor,
    this.textColor = Colors.white,
    this.isLoading = false,
    this.gradient = AppColors.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: isLoading ? null : onPressed,
      child: Ink(
        height: height,
        width: width,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
        ),

        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (buttonIcon != null) ...[
                      Icon(
                        buttonIcon,
                        size: iconSize,
                        color: iconColor ?? textColor,
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (text != null)
                      Text(
                        text!,
                        style: GoogleFonts.poppins(
                          color: textColor,
                          fontSize: textSized,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
