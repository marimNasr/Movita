import 'package:flutter/material.dart';
import 'package:movita/core/animation/slide_animation.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:movita/presentation/screens/item_page/item_page.dart';
import 'package:movita/presentation/widgets/item_page_widgets/item_column.dart';

class ClickableMediaContainer extends StatefulWidget {
  final Movie media;

  const ClickableMediaContainer({super.key, required this.media});

  @override
  State<ClickableMediaContainer> createState() =>
      _ClickableMediaContainerState();
}

class _ClickableMediaContainerState extends State<ClickableMediaContainer> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // use slide transition to navigate to item page
        Navigator.of(
          context,
        ).push(SlidePageRoute(page: ItemPage(mediaItem: widget.media)));
      },
      child: ItemColumn(
        imageUrl: widget.media.poster_path,
        title: widget.media.displayTitle,
        subtitle: null,
        imageHeightFactor: 0.25,
      ),
    );
  }
}
