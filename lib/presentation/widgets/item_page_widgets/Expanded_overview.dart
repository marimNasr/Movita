import 'package:flutter/material.dart';
import 'package:movita/core/theme/app_theme.dart';

class ExpandedOverview extends StatefulWidget {
  final String overview;
  const ExpandedOverview({super.key, required this.overview});

  @override
  State<ExpandedOverview> createState() => _ExpandedOverviewState();
}

class _ExpandedOverviewState extends State<ExpandedOverview> {
  // expanded text when clicked on 'Read More'
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.overview,
          maxLines: isExpanded ? null : 4,
          overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: MediaQuery.sizeOf(context).height * 0.020,
            color: Colors.white70,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? 'Read Less' : 'Read More',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: MediaQuery.sizeOf(context).height * 0.018,
              color: AppTheme.goldenColor,
            ),
          ),
        ),
      ],
    );
  }
}
