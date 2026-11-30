import 'package:flutter/material.dart';

import 'models/book.dart';
import 'screens/home_screen.dart';
import 'screens/my_listings_screen.dart';
import 'screens/book_details_screen.dart';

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

  int _selectedIndex = 0;

  // Aleya: Add a new book
  void _addListing(Book book) {
    setState(() {
      _books.add(book);
    });
  }

  // Aleya: Update an existing book
  void _updateListing(Book updatedBook) {
    setState(() {
      final index = _books.indexWhere(
        (book) => book.bookID == updatedBook.bookID,
      );

      if (index != -1) {
        _books[index] = updatedBook;
      }
    });
  }

  // Aleya: Delete a book
  void _deleteListing(String bookID) {
    setState(() {
      _books.removeWhere((book) => book.bookID == bookID);
    });
  }

  // Toggle favourite status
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
    final List<Widget> pages = [
      HomeScreen(
        books: _books,
        onToggleFavorite: _toggleFavorite,

        // Sheril: Navigate to Book Details Page
        onBookTap: (book) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookDetailsScreen(book: book),
            ),
          );
        },
      ),

      MyListingsScreen(
        books: _books,
        onAddListing: _addListing,
        onUpdateListing: _updateListing,
        onDeleteListing: _deleteListing,
      ),
    ];

    return MaterialApp(
      title: 'Book Exchange',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),

      // Disable overscroll stretch effect
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        overscroll: false,
      ),

      home: Builder(
        builder: (context) {
          final List<Widget> pages = [
            HomeScreen(
              books: _books,
              onToggleFavorite: _toggleFavorite,

              // Sheril: Navigate to Book Details Page
              onBookTap: (book) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailsScreen(book: book),
                  ),
                );
              },
            ),

            MyListingsScreen(
              books: _books,
              onAddListing: _addListing,
              onUpdateListing: _updateListing,
              onDeleteListing: _deleteListing,
            ),
          ];

          return Scaffold(
            body: IndexedStack(index: _selectedIndex, children: pages),

            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,

              onDestinationSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },

              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book),
                  label: 'My Listings',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
