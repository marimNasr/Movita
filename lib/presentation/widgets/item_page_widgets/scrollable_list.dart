import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/credits/credits_model.dart';
import 'package:movita/presentation/widgets/HomeWidgets/clickable_media_container.dart';
import 'package:movita/presentation/widgets/item_page_widgets/item_column.dart';

class ScrollableList extends StatelessWidget {
  final List<Credits>? cast;
  final List<Movie>? media;

  const ScrollableList({super.key, this.cast, this.media});

  @override
  Widget build(BuildContext context) {
    if (cast != null && cast!.isNotEmpty) {
      return _buildHorizontalList(
        itemCount: cast!.length,
        itemBuilder: (index) => ItemColumn(
          imageUrl: cast![index].profile_path,
          title: cast![index].name,
          subtitle: cast![index].character,
        ),
      );
    } else if (media != null && media!.isNotEmpty) {
      return _buildHorizontalList(
        itemCount: media!.length,
        itemBuilder: (index) => ClickableMediaContainer(media: media![index]),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildHorizontalList({
    required int itemCount,
    required Widget Function(int) itemBuilder,
  }) {
    // make it takes the highet it needs only not a fixed height
    return SizedBox(
      height: ScreenSize.height * 0.3,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(right: ScreenSize.width * 0.05),
          child: SizedBox(
            width: ScreenSize.width * 0.4,
            child: itemBuilder(index),
          ),
        ),
      ),
    );
  }
}
