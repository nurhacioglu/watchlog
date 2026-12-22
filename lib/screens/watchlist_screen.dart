import 'package:flutter/material.dart';
import '../data/sample_media.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import 'detail_screen.dart';

class WatchlistScreen extends StatelessWidget {
  final Set<String> watchlistIds;
  final ValueChanged<MediaItem> onToggleWatchlist;

  const WatchlistScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  Widget build(BuildContext context) {
    final savedItems = sampleMediaList
        .where((item) => watchlistIds.contains(item.id))
        .toList();

    if (savedItems.isEmpty) {
      return const Center(
        child: Text('İzleme listen henüz boş. Detay ekranından ekleyebilirsin.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: savedItems.length,
      itemBuilder: (context, index) {
        final item = savedItems[index];
        return MediaCard(
          item: item,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(
                  item: item,
                  isSaved: true,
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