class MediaItem {
  final String id;
  final String title;
  final String type;
  final String genre;
  final int year;
  final double rating;
  final String synopsis;

  const MediaItem({
    required this.id,
    required this.title,
    required this.type,
    required this.genre,
    required this.year,
    required this.rating,
    required this.synopsis,
  });
}