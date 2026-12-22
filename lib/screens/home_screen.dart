import 'package:flutter/material.dart';
import '../data/sample_media.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final Set<String> watchlistIds;
  final ValueChanged<MediaItem> onToggleWatchlist;

  const HomeScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sampleMediaList.length,
      itemBuilder: (context, index) {
        final item = sampleMediaList[index];
        return MediaCard(
          item: item,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(
                  item: item,
                  isSaved: watchlistIds.contains(item.id),
                  onToggleSave: () => onToggleWatchlist(item),
                ),
              ),
            );
          },
        );
      },
    );
  }
}