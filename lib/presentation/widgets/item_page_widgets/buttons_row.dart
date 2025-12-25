import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width:
              ScreenSize.width * 0.42, // Fixed width for consistent button size
          height: ScreenSize.height * 0.06,
          child: CustomOutlinedButton(
            color: AppTheme.neutralColor,
            onPressed: () {
              // Handle watched action
            },
            child: const Text(
              'Watched',
              style: TextStyle(color: AppTheme.primaryColor),
            ),
          ),
        ),
        SizedBox(width: ScreenSize.width * 0.05), // Spacing between buttons
        SizedBox(
          width:
              ScreenSize.width * 0.42, // Fixed width for consistent button size
          height: ScreenSize.height * 0.06,
          child: FilledButton(
            //same button style as the primary button in the app(curvies,..)
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.secondaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
              ),
            ),
            onPressed: () {
              // Handle save action
            },
            child: Text(
              'Save',
              style: TextStyle(
                color: AppTheme.primaryColor,

                fontWeight: FontWeight.w400,
                fontSize: ScreenSize.height * 0.024,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Assuming CustomOutlinedButton is defined elsewhere in the project
class CustomOutlinedButton extends StatelessWidget {
  final Color color;
  final VoidCallback onPressed;
  final Widget child;

  const CustomOutlinedButton({
    super.key,
    required this.color,
    required this.onPressed,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(side: BorderSide(color: color)),
      onPressed: onPressed,
      child: child,
    );
  }
}
