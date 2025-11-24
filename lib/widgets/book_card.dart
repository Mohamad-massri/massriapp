import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/book.dart';
import '../providers/app_state.dart';

class BookCard extends StatelessWidget {
  final Book book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final isFav = appState.isFavorite(book.id);

    return Card(
      elevation: 2.0, // Reduced elevation
      margin: const EdgeInsets.all(2.0), // Very small margin
      child: InkWell(
        onTap: () {
          context.go('/book/${book.id}');
        },
        child: Padding(
          padding: const EdgeInsets.all(6.0), // Smaller padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Book Image
              Expanded(
                flex: 3, // More space for image
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4.0),
                    child: Image.asset(
                      book.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4.0),

              // Book Title
              Text(
                book.title,
                style: const TextStyle(
                  fontSize: 11, // Smaller font
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              // Author Name
              Text(
                book.author,
                style: const TextStyle(
                  fontSize: 9, // Very small font
                  color: Colors.grey,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 2.0),

              // Price and Favorite Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Price
                  Text(
                    '\$${book.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 10, // Small price text
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),

                  // Favorite Icon Button
                  SizedBox(
                    width: 24, // Very small button
                    height: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                        size: 16, // Small icon
                      ),
                      onPressed: () {
                        appState.toggleFavorite(book.id);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
