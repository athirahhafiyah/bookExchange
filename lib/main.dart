import 'package:flutter/material.dart';
import 'models/book.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BookExchangeApp());
}

class BookExchangeApp extends StatefulWidget {
  const BookExchangeApp({super.key});

  @override
  State<BookExchangeApp> createState() => _BookExchangeAppState();
}

class _BookExchangeAppState extends State<BookExchangeApp> {
  final List<Book> _books = List.of(sampleBooks);

  void _toggleFavorite(String bookID) {
    setState(() {
      final index = _books.indexWhere((b) => b.bookID == bookID);
      if (index != -1) {
        _books[index] = _books[index].copyWith(
          isFavorite: !_books[index].isFavorite,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Exchange',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: HomeScreen(
        books: _books,
        onToggleFavorite: _toggleFavorite,
      ),
    );
  }
}