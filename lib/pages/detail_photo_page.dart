import 'package:flutter/material.dart';
import '../models/photo.dart';

/// Halaman detail untuk menampilkan gambar ukuran penuh dan informasi foto.
class DetailPhotoPage extends StatelessWidget {
  final Photo photo;

  const DetailPhotoPage({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Foto #${photo.id}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                photo.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) => const ColoredBox(
                  color: Colors.black12,
                  child: Center(
                    child: Icon(Icons.broken_image, size: 48),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(photo.title, style: textTheme.headlineSmall),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoRow(label: 'ID Foto', value: '#${photo.id}'),
                  const Divider(),
                  _InfoRow(label: 'Album ID', value: 'Album #${photo.albumId}'),
                  const Divider(),
                  _InfoRow(label: 'URL Gambar', value: photo.imageUrl),
                  const Divider(),
                  _InfoRow(label: 'URL Preview', value: photo.thumbnailUrl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(child: Text(value)),
      ],
    );
  }
}
