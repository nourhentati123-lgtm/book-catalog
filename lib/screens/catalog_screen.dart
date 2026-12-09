import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/card_book.dart';
import '../theme_notifier.dart';
import 'favorites_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Catalog"),
        elevation: 10,
        leading: const Icon(Icons.menu_book),
        actions: [
          IconButton(
            tooltip: isDark ? "Mode clair" : "Mode sombre",
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeNotifier.value =
                  isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
          IconButton(
            tooltip: "Favoris",
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(),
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