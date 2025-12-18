import 'package:flutter/material.dart';
import 'homescreen.dart';
import 'librarycell.dart';
import 'detailsscreen.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: HomeScreen.books.length,
          itemBuilder: (context, index) {
            final book = HomeScreen.books[index];
            return LibraryCell(
              book: book,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/details',
                  arguments: book,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
