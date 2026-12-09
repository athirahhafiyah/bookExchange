import 'package:flutter/material.dart';

import '../models/book.dart';

class AddEditListingScreen extends StatefulWidget {
  final List<Book> books;
  final Book? existingBook;
  final String sellerContact;

  const AddEditListingScreen({
    super.key,
    required this.books,
    this.existingBook,
    required this.sellerContact,
  });

  @override
  State<AddEditListingScreen> createState() => _AddEditListingScreenState();
}

class _AddEditListingScreenState extends State<AddEditListingScreen> {
  final _formKey = GlobalKey<FormState>();

  static const String currentUser = 'Nurin Arissa';

  late final TextEditingController _titleController;
  late final TextEditingController _categoryController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _contactController;

  String _selectedCondition = 'Like new';
  String _selectedStatus = 'Available';

  final List<String> _conditions = ['New', 'Like new', 'Good', 'Fair', 'Worn'];

  @override
  void initState() {
    super.initState();

    // Fill the form with existing book details when editing
    final book = widget.existingBook;

    _titleController = TextEditingController(text: book?.title ?? '');

    _categoryController = TextEditingController(text: book?.category ?? '');

    _descriptionController = TextEditingController(
      text: book?.description ?? '',
    );

    _priceController = TextEditingController(
      text: book?.price.toString() ?? '',
    );

    _contactController = TextEditingController(
      text: book?.sellerContact ?? widget.sellerContact,
    );

    _selectedCondition = book?.condition ?? 'Like new';
    _selectedStatus = book?.status ?? 'Available';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _contactController.dispose();

    super.dispose();
  }

  // Check whether the book title already exists
  String? _validateDuplicateTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter the book title.';
    }

    final enteredTitle = value.trim().toLowerCase();

    final isDuplicate = widget.books.any((book) {
      final sameTitle = book.title.trim().toLowerCase() == enteredTitle;

      final sameSeller =
          book.sellerName.trim().toLowerCase() == currentUser.toLowerCase();

      final isDifferentBook = book.bookID != widget.existingBook?.bookID;

      return sameTitle && sameSeller && isDifferentBook;
    });

    if (isDuplicate) {
      return 'You have already listed this book.';
    }

    return null;
  }

  // Save the new or updated listing
  void _saveListing() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final existingBook = widget.existingBook;

    final newBook = Book(
      bookID:
          existingBook?.bookID ?? 'B${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      category: _categoryController.text.trim(),
      description: _descriptionController.text.trim(),
      condition: _selectedCondition,
      status: _selectedStatus,
      price: double.parse(_priceController.text.trim()),
      sellerName: currentUser,
      sellerContact: _contactController.text.trim(),
      isFavorite: existingBook?.isFavorite ?? false,
    );

    Navigator.pop(context, newBook);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingBook != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Listing' : 'Add New Listing'),
        centerTitle: true,
        backgroundColor: const Color(0xFFCB7087),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Book Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              // Book title
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Book Title',
                  border: OutlineInputBorder(),
                ),
                validator: _validateDuplicateTitle,
              ),

              const SizedBox(height: 16),

              // Category
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  hintText: 'e.g. Programming',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the book category.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Description
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a description.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Condition
              DropdownButtonFormField<String>(
                initialValue: _selectedCondition,
                decoration: const InputDecoration(
                  labelText: 'Book Condition',
                  border: OutlineInputBorder(),
                ),
                items: _conditions.map((condition) {
                  return DropdownMenuItem(
                    value: condition,
                    child: Text(condition),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCondition = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 16),

              // Price
              TextFormField(
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Price (RM)',
                  border: OutlineInputBorder(),
                  prefixText: 'RM ',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the book price.';
                  }

                  final price = double.tryParse(value.trim());

                  if (price == null || price <= 0) {
                    return 'Enter a valid price greater than RM 0.';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Seller contact
              TextFormField(
                controller: _contactController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Seller Contact',
                  hintText: 'Enter your email or phone number',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your contact details.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Listing status
              DropdownButtonFormField<String>(
                initialValue: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Listing Status',
                  border: OutlineInputBorder(),
                ),
                items: ['Available', 'Sold'].map((status) {
                  return DropdownMenuItem(value: status, child: Text(status));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedStatus = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 24),

              // Save button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveListing,
                  child: Text(isEditing ? 'Update Listing' : 'Save Listing'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
