import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import 'profile_screen.dart';
import 'news_detail_screen.dart';  // ⬅ sudah ditambahkan

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Daftar berita dummy dengan URL gambar
  final List<Map<String, String>> dummyNews = const [
    {
      'title': 'Teknologi AI Terbaru',
      'summary': 'Analisis mendalam mengenai dampak Kecerdasan Buatan.',
      'image': 'https://picsum.photos/id/10/400/300'
    },
    {
      'title': 'Kenaikan Harga Pangan',
      'summary': 'Prediksi ekonomi dan dampaknya pada konsumen.',
      'image': 'https://picsum.photos/id/20/400/300'
    },
    {
      'title': 'Tim Lokal Menangkan E-Sports',
      'summary': 'Sorotan pada tim muda yang mendominasi turnamen.',
      'image': 'https://picsum.photos/id/30/400/300'
    },
    {
      'title': 'Gaya Hidup Minimalis',
      'summary': 'Tren dan tips memulai hidup dengan lebih sedikit barang.',
      'image': 'https://picsum.photos/id/40/400/300'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;
    final theme = Theme.of(context);

    // Menampilkan nama dari orang yang login
    final displayName =
        user?.displayName ?? user?.email?.split('@').first ?? 'Pengguna';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Portal Berita',
          style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          IconButton(
            icon:
                Icon(Icons.person_outline, color: theme.colorScheme.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ProfileScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () => authService.signOut(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Ucapan Selamat Datang
          Text(
            'Halo, $displayName!',
            style: theme.textTheme.headlineLarge,
          ),
          Text(
            'Temukan berita terbaru dan terpercaya hari ini.',
            style: theme.textTheme.titleMedium
                ?.copyWith(color: Colors.grey.shade600),
          ),

          const Divider(height: 30),

          // Judul Daftar Berita
          Text(
            'Berita Terpopuler',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 15),

          // ======== LIST BERITA ========
          ...dummyNews.map((berita) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NewsDetailScreen(
                          title: berita['title']!,
                          summary: berita['summary']!,
                          image: berita['image']!,
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(15),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar Berita
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            berita['image']!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 15),

                        // Detail Berita
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                berita['title']!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                berita['summary']!,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 14,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Baca Selengkapnya >>',
                                style: TextStyle(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
          // ==================================
        ],
      ),
    );
  }
}
