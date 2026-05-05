import 'package:flutter/material.dart';
import 'catalog_page.dart';

void main() {
  runApp(const CinelogApp());
}

class CinelogApp extends StatelessWidget {
  const CinelogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinelog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E0C0A),
      ),
      home: const CatalogPage(),
    );
  }
}