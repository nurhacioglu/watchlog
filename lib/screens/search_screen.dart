import 'package:flutter/material.dart';
import '../data/sample_media.dart';
import '../models/media_item.dart';
import '../widgets/media_card.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final Set<String> watchlistIds;
  final ValueChanged<MediaItem> onToggleWatchlist;

  const SearchScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  String _selectedType = 'Tümü';

  @override
  Widget build(BuildContext context) {
    final filtered = sampleMediaList.where((item) {
      final matchesQuery = item.title.toLowerCase().contains(_query.toLowerCase());
      final matchesType = _selectedType == 'Tümü' || item.type == _selectedType;
      return matchesQuery && matchesType;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Film veya dizi ara...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: ['Tümü', 'Film', 'Dizi'].map((type) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(type),
                  selected: _selectedType == type,
                  onSelected: (_) => setState(() => _selectedType = type),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              return MediaCard(
                item: item,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(
                        item: item,
                        isSaved: widget.watchlistIds.contains(item.id),
                        onToggleSave: () => widget.onToggleWatchlist(item),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}