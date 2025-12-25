import 'package:flutter/material.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final Widget? icon;

  const CustomOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color),
        shape: Theme.of(
          context,
        ).outlinedButtonTheme.style?.shape?.resolve(<WidgetState>{}),
        textStyle: Theme.of(
          context,
        ).outlinedButtonTheme.style?.textStyle?.resolve(<WidgetState>{}),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[icon!, SizedBox(width: 8.0)],
          Text(text),
        ],
      ),
    );
  }
}
