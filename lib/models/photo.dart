/// Model data satu foto dari JSONPlaceholder API.
class Photo {
  final int id;
  final int albumId;
  final String title;
  final String imageUrl;
  final String thumbnailUrl;

  const Photo({
    required this.id,
    required this.albumId,
    required this.title,
    required this.imageUrl,
    required this.thumbnailUrl,
  });

  /// Mengubah satu item JSON dari JSONPlaceholder menjadi objek Photo.
  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: (map['id'] as num).toInt(),
      albumId: (map['albumId'] as num).toInt(),
      title: (map['title'] as String?) ?? '',
      imageUrl: (map['url'] as String?) ?? '',
      thumbnailUrl: (map['thumbnailUrl'] as String?) ?? '',
    );
  }
}
