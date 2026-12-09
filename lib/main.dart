import 'package:flutter/material.dart';
import './screens/catalog_screen.dart';

void main() {
  runApp(const AppBook());
}

class AppBook extends StatelessWidget {
  const AppBook({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
        ),
      ),
      home: const CatalogScreen(),
    );
  }
}