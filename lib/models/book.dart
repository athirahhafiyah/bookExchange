class Book {
  final String bookID;
  final String title;
  final String category;
  final String description;
  final String condition;
  final String status;
  final double price;
  final String sellerName;
  final String sellerContact;
  final bool isFavorite;

  const Book({
    required this.bookID,
    required this.title,
    required this.category,
    required this.description,
    required this.condition,
    required this.status,
    required this.price,
    required this.sellerName,
    required this.sellerContact,
    this.isFavorite = false,
  });

  Book copyWith({
    String? bookID,
    String? title,
    String? category,
    String? description,
    String? condition,
    String? status,
    double? price,
    String? sellerName,
    String? sellerContact,
    bool? isFavorite,
  }) {
    return Book(
      bookID: bookID ?? this.bookID,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      condition: condition ?? this.condition,
      status: status ?? this.status,
      price: price ?? this.price,
      sellerName: sellerName ?? this.sellerName,
      sellerContact: sellerContact ?? this.sellerContact,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  //Convert book object into JSON
  Map<String, dynamic> toJson() {
    return {
      'bookID': bookID,
      'title': title,
      'category': category,
      'description': description,
      'condition': condition,
      'status': status,
      'price': price,
      'sellerName': sellerName,
      'sellerContact': sellerContact,
      'isFavourite': isFavorite,
    };
  }

  // Convert JSON back into book object
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      bookID: json['bookID'],
      title: json['title'],
      category: json['category'],
      description: json['description'],
      condition: json['condition'],
      status: json['status'],
      price: (json['price'] as num).toDouble(),
      sellerName: json['sellerName'],
      sellerContact: json['sellerContact'],
      isFavorite: json['isFavourite'] ?? false,
    );
  }
}

const List<Book> sampleBooks = [
  Book(
    bookID: 'B001',
    title: 'Discrete Math, 8th ed.',
    category: 'Mathematics',
    description: 'Clean pages, minimal pencil notes on Chapter 2.',
    condition: 'Like new',
    status: 'Available',
    price: 25.00,
    sellerName: 'Izzat Hakim',
    sellerContact: 'izzat@live.iium.edu.my',
    isFavorite: true,
  ),
  Book(
    bookID: 'B002',
    title: 'Intro to ML, Rosen',
    category: 'Data Science',
    description: 'Lightly used for one semester, cover intact.',
    condition: 'Good',
    status: 'Available',
    price: 15.00,
    sellerName: 'Sara Ali',
    sellerContact: '019-3431122',
  ),
  Book(
    bookID: 'B003',
    title: 'Ds Algo in Dart',
    category: 'Programming',
    description: 'Highlighted key code examples, all pages complete.',
    condition: 'Fair',
    status: 'Available',
    price: 8.00,
    sellerName: 'Wan Ariff',
    sellerContact: 'wariff@gmail.com',
  ),
  Book(
    bookID: 'B004',
    title: 'Programming Pearls',
    category: 'Programming',
    description: 'Creased spine and worn cover, readable inside.',
    condition: 'Worn',
    status: 'Available',
    price: 3.00,
    sellerName: 'Aina Sofea',
    sellerContact: '011-4210778',
  ),
  Book(
    bookID: 'B005',
    title: 'Statistics, Freeman',
    category: 'Mathematics',
    description: 'Almost untouched, bought new last semester.',
    condition: 'Like new',
    status: 'Available',
    price: 30.00,
    sellerName: 'Danial Zulfikar',
    sellerContact: 'danialz@live.iium.edu.my',
    isFavorite: true,
  ),
];
