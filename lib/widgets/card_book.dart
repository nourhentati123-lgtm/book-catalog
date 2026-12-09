import 'package:flutter/material.dart';
import '../models/book.dart';
import '../screens/book_detail_screen.dart';

class CardBook extends StatefulWidget {
  final Book book;
  final VoidCallback? onChanged;

  const CardBook({super.key, required this.book, this.onChanged});

  @override
  State<CardBook> createState() => _CardBookState();
}

class _CardBookState extends State<CardBook> {
  Widget verifyImage() {
    return widget.book.imageUrl == null
        ? const Icon(Icons.book, size: 50)
        : Image.asset(
            widget.book.imageUrl!,
            width: 60,
            height: 70,
            fit: BoxFit.cover,
          );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Card(
      margin: const EdgeInsets.all(15),
      child: ListTile(
        leading: verifyImage(),
        title: Text(book.title),
        subtitle: Text(book.author),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                book.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: book.isFavorite ? Colors.red : Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  book.isFavorite = !book.isFavorite;
                });
                widget.onChanged?.call();
              },
            ),
            const Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookDetailScreen(book: book),
            ),
          ).then((_) {
            setState(() {});
            widget.onChanged?.call();
          });
        },
      ),
    );
  }
}