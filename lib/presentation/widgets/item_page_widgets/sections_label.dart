import 'package:flutter/material.dart';

class SectionsLabel extends StatelessWidget {
  final String label;
  const SectionsLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.displaySmall!.copyWith(
        color: Colors.white70,
        fontWeight: FontWeight.w500,
      ),
      textAlign: TextAlign.left,
    );
  }
}
