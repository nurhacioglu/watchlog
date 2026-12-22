import 'package:flutter/material.dart';
import '../models/media_item.dart';

class DetailScreen extends StatefulWidget {
  final MediaItem item;
  final bool isSaved;
  final VoidCallback onToggleSave;

  const DetailScreen({
    super.key,
    required this.item,
    required this.isSaved,
    required this.onToggleSave,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool _saved;

  @override
  void initState() {
    super.initState();
    _saved = widget.isSaved;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${item.type} • ${item.genre} • ${item.year}'),
            const SizedBox(height: 8),
            Text('Puan: ★ ${item.rating.toStringAsFixed(1)}'),
            const SizedBox(height: 16),
            Text(item.synopsis),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  widget.onToggleSave();
                  setState(() => _saved = !_saved);
                },
                icon: Icon(_saved ? Icons.check : Icons.bookmark_add),
                label: Text(_saved ? 'Listemde Kayıtlı' : 'İzleme Listeme Ekle'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}