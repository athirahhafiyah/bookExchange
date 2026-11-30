import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/condition_badge.dart';

class HomeScreen extends StatefulWidget {
  final List<Book> books;
  final ValueChanged<String> onToggleFavorite;

  const HomeScreen({
    super.key,
    required this.books,
    required this.onToggleFavorite,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  bool _favouritesOnly = false;
  String _selectedCondition = 'All';

  static const _conditions = ['All', 'New', 'Like new', 'Good', 'Fair', 'Worn'];

  @override
  Widget build(BuildContext context) {
    final filteredBooks = widget.books.where((book) {
      final matchesSearch = book.title
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          book.category.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesFav = !_favouritesOnly || book.isFavorite;
      final matchesCondition = _selectedCondition == 'All' ||
          book.condition.toLowerCase() == _selectedCondition.toLowerCase();
      return matchesSearch && matchesFav && matchesCondition;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Exchange'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find second-hand textbooks for your studies!',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search textbook...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilterChip(
                    avatar: Icon(
                      _favouritesOnly ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: _favouritesOnly ? Colors.red : null,
                    ),
                    label: const Text('Favourites Only'),
                    selected: _favouritesOnly,
                    onSelected: (val) => setState(() => _favouritesOnly = val),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedCondition,
                  items: _conditions
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedCondition = val);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Available Books (${filteredBooks.length})',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: filteredBooks.isEmpty
                  ? const Center(child: Text('No matching textbooks found.'))
                  : ListView.builder(
                      itemCount: filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(12),
                            leading: Container(
                              width: 48,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.menu_book),
                            ),
                            title: Text(
                              book.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text(
                                    'RM ${book.price.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  ConditionBadge(condition: book.condition),
                                ],
                              ),
                            ),
                            trailing: IconButton(
                              icon: Icon(
                                book.isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: book.isFavorite ? Colors.red : null,
                              ),
                              onPressed: () =>
                                  widget.onToggleFavorite(book.bookID),
                            ),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Selected: ${book.title} (Book Details screen)',
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}