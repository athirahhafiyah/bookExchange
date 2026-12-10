import 'package:flutter/material.dart';
import 'package:book_exchange/screens/about_screen.dart';

import '../models/book.dart';

class ProfileScreen extends StatefulWidget {
  final List<Book> books;
  final String sellerContact;
  final ValueChanged<String> onContactChanged;
  final ValueChanged<String> onNameChanged; // AJ ALEYA TAMBAH SINI

  const ProfileScreen({
    super.key,
    required this.books,
    required this.sellerContact,
    required this.onContactChanged,
    required this.onNameChanged, // SINI AJ
  });

  static const String currentUser = 'Nurin Arissa';

  List<Book> get myBooks {
    return books.where((book) {
      return book.sellerName.trim().toLowerCase() == currentUser.toLowerCase();
    }).toList();
  }

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _nickname = 'Nurin Arissa';
  String _matricNo = '2314321';

  final _nicknameCtrl = TextEditingController();
  final _matricNoCtrl = TextEditingController();
  final _contactCtrl = TextEditingController();
  bool _editing = false;

  int _ringIndex = 0;
  final _ringColors = [
    const Color(0xFFCB7087), // Dusty Rose
    const Color(0xFF8DB8A5), // Sage Green
    const Color(0xFF9B9BCB), // Muted Lavender
  ];
  @override
  void initState() {
    super.initState();
    _nicknameCtrl.text = _nickname;
    _matricNoCtrl.text = _matricNo;
    _contactCtrl.text = widget.sellerContact;
  }

  @override
  void dispose() {
    _nicknameCtrl.dispose();
    _matricNoCtrl.dispose();
    _contactCtrl.dispose();
    super.dispose();
  }

  List<Book> get myBooks {
    return widget.books.where((book) {
      return book.sellerName.trim().toLowerCase() == 'nurin arissa';
    }).toList();
  }

  int get _listedCount => myBooks.length;

  int get _soldCount {
    return myBooks
        .where((book) => book.status.trim().toLowerCase() == 'sold')
        .length;
  }

  int get _availableCount {
    return myBooks
        .where((book) => book.status.trim().toLowerCase() == 'available')
        .length;
  }

  double get _soldBooksValue {
    return myBooks
        .where((book) => book.status.trim().toLowerCase() == 'sold')
        .fold(0.0, (total, book) => total + book.price);
  }

  Future<void> _showEditDialog() async {
    // Load current values into the text fields before opening
    _nicknameCtrl.text = _nickname;
    _matricNoCtrl.text = _matricNo;
    _contactCtrl.text = widget.sellerContact;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nicknameCtrl,
                decoration: const InputDecoration(labelText: 'Nickname'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _matricNoCtrl,
                decoration: const InputDecoration(labelText: 'Matric No.'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _contactCtrl,
                decoration: const InputDecoration(labelText: 'Contact Details'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFCB7087),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        if (_nicknameCtrl.text.trim().isNotEmpty) {
          _nickname = _nicknameCtrl.text.trim();
        }
        if (_matricNoCtrl.text.trim().isNotEmpty) {
          _matricNo = _matricNoCtrl.text.trim();
        }
      });

      widget.onNameChanged(_nickname); // SINI JUGAK AJ
      widget.onContactChanged(_contactCtrl.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: const Color(0xFFCB7087),
        foregroundColor: Colors.white,
        elevation: 2,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile icon
                GestureDetector(
                  onDoubleTap: () =>
                      setState(() => _ringIndex = (_ringIndex + 1) % 3),
                  child: CircleAvatar(
                    radius: 37,
                    backgroundColor: _ringColors[_ringIndex],
                    child: const CircleAvatar(
                      radius: 34,
                      backgroundImage: NetworkImage(
                        'https://picsum.photos/200',
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                // Profile header
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _nickname,
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _matricNo,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.sellerContact.isEmpty
                            ? 'No contact details added'
                            : widget.sellerContact,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),

            Row(
              children: [
                _buildStatCard(
                  label: 'Listed Books',
                  count: _listedCount.toString(),
                  icon: Icons.library_books,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  label: 'Available Books',
                  count: _availableCount.toString(),
                  icon: Icons.check_circle,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  label: 'Sold Books',
                  count: _soldCount.toString(),
                  icon: Icons.sell,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  label: 'Value of Sold Books',
                  count: 'RM ${_soldBooksValue.toStringAsFixed(2)}',
                  icon: Icons.payments,
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),

            Card(
              child: ListTile(
                leading: Icon(Icons.settings),
                title: Text('Accounts Settings'),
                subtitle: Text('Update your profile here'),
                trailing: Icon(Icons.chevron_right),
                onTap: _showEditDialog,
              ),
            ),

            const SizedBox(height: 8),

            Card(
              child: ListTile(
                leading: Icon(Icons.info),
                title: Text('About App'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String label,
    required String count,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.pink, size: 24),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
