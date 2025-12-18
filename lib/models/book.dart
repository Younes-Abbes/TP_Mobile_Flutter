class Book {
  final int? id; // Database ID
  final String name;
  final String imageAsset;
  final double price;
  final String description;

  Book({
    this.id,
    required this.name,
    required this.imageAsset,
    required this.price,
    required this.description,
  });

  // Convert Book to Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imageAsset': imageAsset,
      'price': price,
      'description': description,
    };
  }

  // Create Book from Map (SQLite)
  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'],
      name: map['name'],
      imageAsset: map['imageAsset'],
      price: map['price'],
      description: map['description'],
    );
  }

  // Create a copy with updated fields
  Book copyWith({
    int? id,
    String? name,
    String? imageAsset,
    double? price,
    String? description,
  }) {
    return Book(
      id: id ?? this.id,
      name: name ?? this.name,
      imageAsset: imageAsset ?? this.imageAsset,
      price: price ?? this.price,
      description: description ?? this.description,
    );
  }
}
