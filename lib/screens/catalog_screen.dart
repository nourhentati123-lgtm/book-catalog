import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/card_book.dart';
import 'favorites_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Catalog"),
        elevation: 10,
        leading: const Icon(Icons.menu_book),
        actions: [
          IconButton(
            tooltip: "Favoris",
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(),
                ),
              ).then((_) => setState(() {}));
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: Book.ALL_BOOKS.length,
        itemBuilder: (context, index) {
          final book = Book.ALL_BOOKS[index];
          return CardBook(book: book);
        },
      ),
    );
  }
}