import 'package:flutter/material.dart';

import '../models/book.dart';
import '../widgets/condition_badge.dart';
import 'add_edit_listing_screen.dart';

class MyListingsScreen extends StatelessWidget {
  final List<Book> books;
  final ValueChanged<Book> onAddListing;
  final ValueChanged<Book> onUpdateListing;
  final ValueChanged<String> onDeleteListing;
  final String sellerContact;
  final String currentUser;

  const MyListingsScreen({
    super.key,
    required this.books,
    required this.onAddListing,
    required this.onUpdateListing,
    required this.onDeleteListing,
    required this.sellerContact,
    required this.currentUser,
  });

  List<Book> get myBooks {
    return books.where((book) {
      return book.sellerName.trim().toLowerCase() ==
          currentUser.trim().toLowerCase();
    }).toList();
  }

  // Open the form for adding or editing a listing
  Future<void> _openForm(BuildContext context, {Book? existingBook}) async {
    final result = await Navigator.push<Book>(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditListingScreen(
          books: books,
          existingBook: existingBook,
          sellerContact: sellerContact,
          currentUser: currentUser,
        ),
      ),
    );

    if (result == null) return;

    if (existingBook == null) {
      onAddListing(result);
    } else {
      onUpdateListing(result);
    }
  }

  // Ask for confirmation before deleting
  Future<void> _confirmDelete(BuildContext context, Book book) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Listing?'),
        content: Text('Are you sure you want to delete "${book.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      onDeleteListing(book.bookID);
    }
  }

  @override
  Widget build(BuildContext context) {
    final listings = myBooks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Listings'),
        centerTitle: true,
        backgroundColor: const Color(0xFFCB7087),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Books',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: listings.isEmpty
                  ? const Center(child: Text('You have no book listings yet.'))
                  : ListView.builder(
                      itemCount: listings.length,
                      itemBuilder: (context, index) {
                        final book = listings[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),

                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),

                            leading: Container(
                              width: 45,
                              height: 55,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.menu_book),
                            ),

                            title: Text(
                              book.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Wrap(
                                spacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text('RM ${book.price.toStringAsFixed(2)}'),
                                  ConditionBadge(condition: book.condition),
                                  Chip(
                                    label: Text(book.status),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ],
                              ),
                            ),

                            trailing: SizedBox(
                              width: 48,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: IconButton(
                                      tooltip: 'Edit listing',
                                      icon: const Icon(Icons.edit, size: 20),
                                      onPressed: () {
                                        _openForm(context, existingBook: book);
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: IconButton(
                                      tooltip: 'Delete listing',
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        _confirmDelete(context, book);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openForm(context),
                icon: const Icon(Icons.add),
                label: const Text('Add New Listing'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
