import 'package:flutter/material.dart';

class NewsDetailScreen extends StatefulWidget {
  final String title;
  final String summary;
  final String image;

  const NewsDetailScreen({
    super.key,
    required this.title,
    required this.summary,
    required this.image,
  });

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  final TextEditingController commentController = TextEditingController();
  
  // Menyimpan komentar lokal
  final List<String> comments = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Gambar Berita
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(widget.image),
          ),

          const SizedBox(height: 20),

          // Judul
          Text(
            widget.title,
            style: theme.textTheme.headlineLarge,
          ),

          const SizedBox(height: 10),

          // Isi Berita
          Text(
            widget.summary,
            style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
          ),

          const Divider(height: 30),

          // ===== KOMENTAR =====
          Text(
            "Komentar",
            style: theme.textTheme.headlineSmall,
          ),

          const SizedBox(height: 12),

          // Form Input Komentar
          TextField(
            controller: commentController,
            decoration: InputDecoration(
              hintText: "Tulis komentar...",
              suffixIcon: IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  if (commentController.text.trim().isEmpty) return;
                  setState(() {
                    comments.add(commentController.text.trim());
                  });
                  commentController.clear();
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          // List Komentar
          ...comments.map((c) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.comment),
              title: Text(c),
            ),
          )),
        ],
      ),
    );
  }
}
