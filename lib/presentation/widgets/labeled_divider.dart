import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

class LabeledDivider extends StatelessWidget {
  final String label;
  final double width; // optional width to limit total divider area

  const LabeledDivider({
    super.key,
    required this.label,
    this.width = 0.7, //  default: 60% of screen width
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenSize.width * width,
      child: Row(
        children: [
          const Expanded(
            child: Divider(thickness: 1, color: AppTheme.neutralColor),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          const Expanded(
            child: Divider(thickness: 1, color: AppTheme.neutralColor),
          ),
        ],
      ),
    );
  }
}
