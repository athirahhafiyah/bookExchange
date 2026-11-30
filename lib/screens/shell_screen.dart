import 'package:flutter/material.dart';
import 'package:book_exchange/models/book.dart';
import 'package:book_exchange/screens/home_screen.dart';
import 'package:book_exchange/screens/my_listings_screen.dart';
import 'package:book_exchange/screens/profile_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;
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
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(book.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Category: ${book.category}'),
            const SizedBox(height: 6),
            Text('Condition: ${book.condition}'),
            const SizedBox(height: 6),
            Text('Price: RM ${book.price.toStringAsFixed(2)}'),
            const SizedBox(height: 6),
            Text('Status: ${book.status}'),
            const SizedBox(height: 12),
            Text(book.description),
            const Divider(height: 20),
            Text(
              'Seller: ${book.sellerName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Contact: ${book.sellerContact}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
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
            books: _books,
            onAddListing: _addListing,
            onUpdateListing: _updateListing,
            onDeleteListing: _deleteListing,
          ),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFF7E3E8),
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
