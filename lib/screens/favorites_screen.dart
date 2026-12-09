import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/card_book.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favorites = Book.ALL_BOOKS.where((b) => b.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Favoris"),
        elevation: 10,
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    "Aucun livre favori",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                return CardBook(
                  book: favorites[index],
                  heroPrefix: "fav",
                  onChanged: () => setState(() {}),
                );
              },
            ),
    );
  }
}