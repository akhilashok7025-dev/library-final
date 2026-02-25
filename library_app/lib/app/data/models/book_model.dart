class Book {
  String? id;
  String title;
  String author;
  String isbn;
  int quantity;
  int available;
  String category;
  String? imageUrl;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.isbn,
    required this.quantity,
    required this.available,
    required this.category,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'author': author,
      'isbn': isbn,
      'quantity': quantity,
      'available': available,
      'category': category,
      'imageUrl': imageUrl,
    };
  }

  factory Book.fromMap(Map<String, dynamic> map, String id) {
    return Book(
      id: id,
      title: map['title'] ?? '',
      author: map['author'] ?? '',
      isbn: map['isbn'] ?? '',
      quantity: map['quantity']?.toInt() ?? 0,
      available: map['available']?.toInt() ?? 0,
      category: map['category'] ?? 'General',
      imageUrl: map['imageUrl'],
    );
  }
}
