import 'package:flutter/material.dart';
import '../app_info.dart';
import '../models/photo.dart';
import '../services/photo_service.dart';
import 'detail_photo_page.dart';

/// Halaman utama yang menampilkan galeri foto dalam bentuk grid responsif.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PhotoService _photoService = PhotoService();
  late Future<List<Photo>> _photosFuture;
  String _kataKunci = '';

  @override
  void initState() {
    super.initState();
    _photosFuture = _photoService.getPhotos();
  }

  Future<void> _muatUlang() async {
    setState(() {
      _photosFuture = _photoService.getPhotos();
    });
    await _photosFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
            onPressed: _muatUlang,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari judul foto...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (value) {
                setState(() => _kataKunci = value.trim().toLowerCase());
              },
            ),
          ),
        ),
      ),
      body: FutureBuilder<List<Photo>>(
        future: _photosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 48, color: Colors.grey),
                    const SizedBox(height: 12),
                    Text(
                      'Gagal memuat galeri:\n${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _muatUlang,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final allPhotos = snapshot.data ?? [];
          final filteredPhotos = allPhotos
              .where((p) => p.title.toLowerCase().contains(_kataKunci))
              .toList();

          if (filteredPhotos.isEmpty) {
            return Center(
              child: Text(
                _kataKunci.isEmpty
                    ? 'Belum ada foto dari API'
                    : 'Tidak ada foto yang cocok',
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _muatUlang,
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Responsif mengikuti lebar layar, minimal 2 kolom dan maksimal 6 kolom
                final crossAxisCount =
                    (constraints.maxWidth / 160).floor().clamp(2, 6);

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.82,
                  ),
                  itemCount: filteredPhotos.length,
                  itemBuilder: (context, index) => _kartu(filteredPhotos[index]),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _kartu(Photo photo) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailPhotoPage(photo: photo)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                photo.thumbnailUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                },
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.broken_image)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                photo.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
