import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

class AboutMediaTableRow extends StatelessWidget {
  final String title;
  final String info;

  const AboutMediaTableRow({Key? key, required this.title, required this.info})
    : super(key: key);

  String _formatText(String text) {
    final words = text.split(' ');
    final lines = <String>[];
    for (int i = 0; i < words.length; i += 3) {
      final end = (i + 3 < words.length) ? i + 3 : words.length;
      lines.add(words.sublist(i, end).join(' '));
    }
    return lines.join('\n');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        bottom: ScreenSize.height * 0.02,
      ), // Space between rows
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //it hase to work with words lke production companies
          SizedBox(
            width: ScreenSize.width * 0.3,
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.neutralColor,
              ),
            ),
          ),
          SizedBox(width: ScreenSize.width * 0.2), // Space between columns
          Expanded(
            flex: 3, // Info takes more space
            child: Text(
              _formatText(info),
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.neutralColor,
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
