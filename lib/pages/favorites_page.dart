import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteBooks = Provider.of<AppState>(context).favoriteBooks;

    return favoriteBooks.isEmpty
        ? const Center(child: Text('You have no favorite yet!'))
        : ListView.builder(
            itemCount: favoriteBooks.length,
            itemBuilder: (context, index) {
              final book = favoriteBooks[index];
              return ListTile(
                leading: Image.network(
                  book.imageUrl,
                  width: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(book.title),
                subtitle: Text(book.author),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () {
                    Provider.of<AppState>(
                      context,
                      listen: false,
                    ).toggleFavorite(book.id);
                  },
                ),
              );
            },
          );
  }
}
