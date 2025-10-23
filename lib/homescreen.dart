import 'package:flutter/material.dart';
import 'models/book.dart';
import 'homecell.dart';
import 'detailsscreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Sample book data
  static final List<Book> books = [
    Book(
      name: 'The Great Gatsby',
      imageAsset: 'assets/the great gatsby.png',
      price: 12.99,
      description:
          'A classic American novel set in the Jazz Age, telling the tragic story of Jay Gatsby and his obsession with Daisy Buchanan. Written by F. Scott Fitzgerald, this timeless masterpiece explores themes of wealth, love, and the American Dream.',
    ),
    Book(
      name: 'The Bookworm',
      imageAsset: 'assets/the bookworm.png',
      price: 14.99,
      description:
          'A charming tale about a passionate reader who finds magic within the pages of books. This delightful story celebrates the joy of reading and the adventures that await between the covers of every book.',
    ),
    Book(
      name: 'Knowledge Will Break the Chains of Slavery',
      imageAsset: 'assets/knowledge will break the cains of slavery.png',
      price: 18.99,
      description:
          'A powerful historical account exploring how education and literacy became tools of liberation. This compelling narrative examines the role of knowledge in the fight for freedom and human dignity.',
    ),
    Book(
      name: 'Daniel in the Lions\' Den',
      imageAsset: 'assets/Daniel in the lions\' Den, 1872.png',
      price: 16.99,
      description:
          'A classic biblical tale brought to life with stunning imagery from 1872. This timeless story of faith, courage, and divine protection continues to inspire readers of all ages.',
    ),
    Book(
      name: 'Patience is a Virtue',
      imageAsset: 'assets/patience is a virtue.png',
      price: 11.99,
      description:
          'A thoughtful exploration of one of life\'s most valuable lessons. Through engaging stories and wisdom, this book teaches the art of patience and its transformative power in our daily lives.',
    ),
    Book(
      name: 'After the Ball',
      imageAsset: 'assets/after the ball.png',
      price: 13.99,
      description:
          'A captivating romance set in the elegant world of high society balls and social gatherings. Follow the enchanting story of love, secrets, and the magic that happens after the dancing ends.',
    ),
    Book(
      name: 'The Scholar\'s Quest',
      imageAsset: 'assets/skeleton reading a desk.png',
      price: 15.99,
      description:
          'A fascinating meditation on the eternal pursuit of knowledge. This unique work explores the dedication of scholars throughout history and the timeless nature of learning and intellectual curiosity.',
    ),
    Book(
      name: 'Vintage World Atlas',
      imageAsset: 'assets/vintage world map.png',
      price: 24.99,
      description:
          'An exquisite collection of historical maps and geographical discoveries. Journey through time and explore the world as it was seen by cartographers of old, beautifully preserved in this stunning atlas.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Store'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search feature coming soon!')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return HomeCell(
            book: book,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(book: book),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
