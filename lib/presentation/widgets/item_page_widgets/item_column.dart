import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';

class ItemColumn extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final String? subtitle;
  final double imageHeightFactor;

  const ItemColumn({
    super.key,
    required this.imageUrl,
    required this.title,
    this.subtitle,
    this.imageHeightFactor = 0.22,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🎬 Image
        Container(
          height: ScreenSize.height * imageHeightFactor,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ScreenSize.width * 0.04),
            color: Colors.grey[300],
            image: imageUrl != null
                ? DecorationImage(
                    image: NetworkImage(
                      'https://image.tmdb.org/t/p/w500$imageUrl',
                    ),
                    fit: BoxFit.fill,
                  )
                : null,
          ),
          child: imageUrl == null
              ? Icon(
                  Icons.image,
                  size: ScreenSize.height * 0.08,
                  color: Colors.grey[600],
                )
              : null,
        ),

        SizedBox(height: ScreenSize.width * 0.02),

        // 🎞 Title
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontSize: ScreenSize.width * 0.04,
            fontWeight: FontWeight.w500,
          ),
        ),

        // Subtitle
        if (subtitle != null && subtitle!.isNotEmpty)
          Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: ScreenSize.width * 0.035,
              color: Colors.grey[600],
            ),
          ),
      ],
    );
  }
}
