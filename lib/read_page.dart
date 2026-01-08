import 'package:flutter/material.dart';
import 'main.dart';

class ReadPage extends StatelessWidget {
  final String title;
  final String story;
  final String image;

  const ReadPage({
    super.key,
    required this.title,
    required this.story,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    bool alreadyFavorite = favoriteBooks.any((book) => book['title'] == title);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(image, height: 200, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(
              story,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              icon: Icon(
                alreadyFavorite ? Icons.favorite : Icons.favorite_border,
              ),
              label: Text(
                alreadyFavorite ? 'Sudah di Favorit' : 'Tambah ke Favorit',
              ),
              onPressed: alreadyFavorite
                  ? null
                  : () {
                      favoriteBooks.add({'title': title, 'image': image});
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Ditambahkan ke Favorit')),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}
