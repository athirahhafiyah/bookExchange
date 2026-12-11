import 'package:flutter/material.dart';
import 'package:book_exchange/models/book.dart';
import 'package:book_exchange/screens/home_screen.dart';
import 'package:book_exchange/screens/my_listings_screen.dart';
import 'package:book_exchange/screens/profile_screen.dart';
import 'package:book_exchange/screens/book_details_screen.dart';

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;
  String _currentUser = 'Nurin Arissa';
  List<Book> _books = List.of(sampleBooks);
  List<Book> _soldBooks = [];
  String _sellerContact = '';

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    final prefs = await SharedPreferences.getInstance();

    final savedBooks = prefs.getString('books');
    final savedSoldBooks = prefs.getString('soldBooks');

    if (!mounted) return;

    setState(() {
      if (savedBooks != null) {
        final List<dynamic> decodedBooks = jsonDecode(savedBooks);

        _books = decodedBooks
            .map((book) => Book.fromJson(Map<String, dynamic>.from(book)))
            .toList();
      }

      if (savedSoldBooks != null) {
        final List<dynamic> decodedSoldBooks = jsonDecode(savedSoldBooks);

        _soldBooks = decodedSoldBooks
            .map((book) => Book.fromJson(Map<String, dynamic>.from(book)))
            .toList();
      }
    });

    if (savedBooks == null) {
      await _saveBooks();
    }

    debugPrint('Books loaded: ${_books.length}');
    debugPrint('Sold books loaded: ${_soldBooks.length}');
  }

  Future<void> _saveBooks() async {
    final prefs = await SharedPreferences.getInstance();

    final encodedBooks = jsonEncode(
      _books.map((book) => book.toJson()).toList(),
    );

    final success = await prefs.setString('books', encodedBooks);

    final encodedSoldBooks = jsonEncode(
      _soldBooks.map((book) => book.toJson()).toList(),
    );

    final soldSuccess = await prefs.setString('soldBooks', encodedSoldBooks);

    debugPrint('Book saved: $success');
    debugPrint('Number of books saved: ${_books.length}');
  }

  void _updateUserName(String name) {
    final oldName = _currentUser;

    setState(() {
      for (int i = 0; i < _books.length; i++) {
        if (_books[i].sellerName.trim().toLowerCase() ==
            oldName.trim().toLowerCase()) {
          _books[i] = _books[i].copyWith(sellerName: name);
        }
      }

      for (int i = 0; i < _soldBooks.length; i++) {
        if (_soldBooks[i].sellerName.trim().toLowerCase() ==
            oldName.trim().toLowerCase()) {
          _soldBooks[i] = _soldBooks[i].copyWith(sellerName: name);
        }
      }

      _currentUser = name;
    });

    _saveBooks();
  }

  void _updateSellerContact(String contact) {
    setState(() {
      _sellerContact = contact;
    });
  }

  void _toggleFavorite(String bookID) {
    setState(() {
      final index = _books.indexWhere((b) => b.bookID == bookID);
      if (index != -1) {
        _books[index] = _books[index].copyWith(
          isFavorite: !_books[index].isFavorite,
        );
      }
    });

    _saveBooks();
  }

  void _addListing(Book newBook) {
    setState(() {
      _books.add(newBook);
    });

    _saveBooks();
  }

  void _updateListing(Book updatedBook) {
    setState(() {
      final index = _books.indexWhere((b) => b.bookID == updatedBook.bookID);
      if (index != -1) {
        _books[index] = updatedBook;
      }

      if (updatedBook.status.trim().toLowerCase() == 'sold') {
        final soldIndex = _soldBooks.indexWhere(
          (b) => b.bookID == updatedBook.bookID,
        );

        if (soldIndex == -1) {
          _soldBooks.add(updatedBook);
        } else {
          _soldBooks[soldIndex] = updatedBook;
        }
      }
    });

    _saveBooks();
  }

  void _deleteListing(String bookID) {
    setState(() {
      _books.removeWhere((b) => b.bookID == bookID);
    });

    _saveBooks();
  }

  void _openBookDetails(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BookDetailsScreen(book: book)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          HomeScreen(
            books: _books,
            onToggleFavorite: _toggleFavorite,
            onBookTap: _openBookDetails,
          ),
          MyListingsScreen(
            currentUser: _currentUser,
            books: _books,
            sellerContact: _sellerContact,
            onAddListing: _addListing,
            onUpdateListing: _updateListing,
            onDeleteListing: _deleteListing,
          ),
          ProfileScreen(
            onNameChanged: _updateUserName,
            books: _books,
            soldBooks: _soldBooks,
            sellerContact: _sellerContact,
            onContactChanged: _updateSellerContact,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color.fromARGB(255, 255, 253, 253),
        indicatorColor: const Color(0xFFCB7087).withValues(alpha: 0.25),
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_outlined),
            selectedIcon: Icon(Icons.list),
            label: 'My Listings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
