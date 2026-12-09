import 'package:flutter/material.dart';
import '../models/book.dart';
import '../theme_notifier.dart';
import 'catalog_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int get _authorsCount => Book.ALL_BOOKS.map((b) => b.author).toSet().length;

  int get _favoritesCount =>
      Book.ALL_BOOKS.where((b) => b.isFavorite).length;

  void _openCatalog() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CatalogScreen()),
    ).then((_) => setState(() {}));
  }

  void _openFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FavoritesScreen()),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF1C1B1A) : const Color(0xFFF5F1E9);
    final cardColor = isDark ? const Color(0xFF2A2826) : Colors.white;
    final titleColor =
        isDark ? const Color(0xFFE8D9C8) : const Color(0xFF493526);
    final textColor =
        isDark ? const Color(0xFFCCCCCC) : const Color(0xFF555555);

    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isDark),
            const SizedBox(height: 20),
            _buildStats(cardColor, titleColor, textColor),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        24,
        MediaQuery.of(context).padding.top + 12,
        24,
        32,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4E342E), Color(0xFF8D6E63)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              tooltip: isDark ? "Mode clair" : "Mode sombre",
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
              ),
              onPressed: () {
                themeNotifier.value =
                    isDark ? ThemeMode.light : ThemeMode.dark;
              },
            ),
          ),
          const Icon(Icons.auto_stories, size: 60, color: Colors.white),
          const SizedBox(height: 16),
          const Text(
            "Bienvenue dans\nvotre bibliothèque",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Explorez les grands classiques de la littérature et gardez vos coups de cœur.",
            style: TextStyle(
              fontSize: 15,
              color: Colors.white70,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _openCatalog,
                  icon: const Icon(Icons.menu_book),
                  label: const Text("Découvrir les livres"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF4E342E),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                tooltip: "Favoris",
                onPressed: _openFavorites,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white24,
                  padding: const EdgeInsets.all(14),
                ),
                icon: Badge(
                  isLabelVisible: _favoritesCount > 0,
                  label: Text("$_favoritesCount"),
                  child: const Icon(Icons.favorite, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStats(Color cardColor, Color titleColor, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _statItem(Icons.library_books, "${Book.ALL_BOOKS.length}", "Livres",
              cardColor, titleColor, textColor),
          const SizedBox(width: 12),
          _statItem(Icons.person, "$_authorsCount", "Auteurs", cardColor,
              titleColor, textColor),
          const SizedBox(width: 12),
          _statItem(Icons.favorite, "$_favoritesCount", "Favoris", cardColor,
              titleColor, textColor),
        ],
      ),
    );
  }

  Widget _statItem(
    IconData icon,
    String value,
    String label,
    Color cardColor,
    Color titleColor,
    Color textColor,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.brown),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            Text(label, style: TextStyle(fontSize: 12, color: textColor)),
          ],
        ),
      ),
    );
  }
}