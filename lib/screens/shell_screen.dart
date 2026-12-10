import 'package:flutter/material.dart';
import 'package:book_exchange/models/book.dart';
import 'package:book_exchange/screens/home_screen.dart';
import 'package:book_exchange/screens/my_listings_screen.dart';
import 'package:book_exchange/screens/profile_screen.dart';
import 'package:book_exchange/screens/book_details_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;
  String _currentUser = 'Nurin Arissa'; // SINI SHERIL
  final List<Book> _books = List.of(sampleBooks);
  String _sellerContact = '';

  void _updateUserName(String name) {
    final oldName = _currentUser;
    setState(() {
      for (int i = 0; i < _books.length; i++) {
        if (_books[i].sellerName.trim().toLowerCase() ==
            oldName.trim().toLowerCase()) {
          _books[i] = _books[i].copyWith(sellerName: name);
        }
      }
      _currentUser = name;
    });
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
  }

  void _addListing(Book newBook) {
    setState(() {
      _books.add(newBook);
    });
  }

  void _updateListing(Book updatedBook) {
    setState(() {
      final index = _books.indexWhere((b) => b.bookID == updatedBook.bookID);
      if (index != -1) {
        _books[index] = updatedBook;
      }
    });
  }

  void _deleteListing(String bookID) {
    setState(() {
      _books.removeWhere((b) => b.bookID == bookID);
    });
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
            currentUser: _currentUser, // SINI JUGAK SHERIL
            books: _books,
            sellerContact: _sellerContact,
            onAddListing: _addListing,
            onUpdateListing: _updateListing,
            onDeleteListing: _deleteListing,
          ),
          ProfileScreen(
            onNameChanged: _updateUserName, // AND SINI JUGAK
            books: _books,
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
