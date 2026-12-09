import 'package:flutter/material.dart';
import '../models/book.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;
  final String heroTag;

  const BookDetailScreen({
    super.key,
    required this.book,
    required this.heroTag,
  });

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF1C1B1A) : const Color(0xFFF5F1E9);
    final cardColor = isDark ? const Color(0xFF2A2826) : Colors.white;
    final titleColor = isDark ? const Color(0xFFE8D9C8) : const Color(0xFF493526);
    final textColor = isDark ? const Color(0xFFCCCCCC) : const Color(0xFF555555);
    final iconColor = isDark ? const Color(0xFFD7B89A) : Colors.brown;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text("Détails du livre"),
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              book.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: book.isFavorite ? Colors.red : iconColor,
            ),
            onPressed: () {
              setState(() {
                book.isFavorite = !book.isFavorite;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Hero(
                  tag: widget.heroTag,
                  child: Container(
                    height: 250,
                    width: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black38,
                          blurRadius: 12,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: book.imageUrl != null
                          ? Image.asset(
                              book.imageUrl!,
                              fit: BoxFit.cover,
                            )
                          : Icon(
                              Icons.menu_book,
                              size: 100,
                              color: iconColor,
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Center(
                child: Text(
                  book.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    infoItem(Icons.person, "Auteur", book.author, iconColor, textColor),
                    infoItem(Icons.menu_book, "Pages", "${book.pages}", iconColor, textColor),
                    infoItem(
                      Icons.calendar_today,
                      "Année",
                      "${book.publicationYear}",
                      iconColor,
                      textColor,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Text(
                "À propos de ce livre",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                book.description,
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.7,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoItem(
    IconData icon,
    String label,
    String value,
    Color iconColor,
    Color textColor,
  ) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 25),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}