import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';

class DetailsRow extends StatelessWidget {
  final Icon rightIcon;
  final String rightDetail;
  final Color rightDetailColor;
  final Icon leftIcon;
  final String leftDetail;
  final Color leftDetailColor;
  const DetailsRow({
    super.key,
    required this.rightIcon,
    required this.rightDetail,
    required this.leftIcon,
    required this.leftDetail,
    required this.rightDetailColor,
    required this.leftDetailColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            leftIcon,
            SizedBox(width: ScreenSize.width * 0.01),
            Text(
              leftDetail,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: ScreenSize.height * 0.020,
                color: leftDetailColor,
              ),
            ),
          ],
        ),
        Row(
          children: [
            rightIcon,
            SizedBox(width: ScreenSize.width * 0.01),
            Text(
              rightDetail,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: ScreenSize.height * 0.020,
                color: rightDetailColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
