import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/book_card.dart';
import '../models/book.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Book> getFilteredBooks(List<Book> allBooks) {
    if (searchQuery.isEmpty) {
      return allBooks;
    }

    // Filter books by title or author (case insensitive)
    return allBooks.where((book) {
      final titleLower = book.title.toLowerCase();
      final authorLower = book.author.toLowerCase();
      final searchLower = searchQuery.toLowerCase();

      return titleLower.contains(searchLower) ||
          authorLower.contains(searchLower);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final allBooks = Provider.of<AppState>(context).allBooks;
    final filteredBooks = getFilteredBooks(allBooks);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar with Clear Button
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8.0,
              vertical: 16.0,
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search by title or author...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),
                ),
              ),
            ),
          ),

          // Section Title with Results Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  searchQuery.isEmpty ? 'Featured Books' : 'Search Results',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                if (searchQuery.isNotEmpty)
                  Text(
                    '${filteredBooks.length} found',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                  ),
              ],
            ),
          ),

          // Grid of Books section
          Expanded(
            child: filteredBooks.isEmpty
                ? Center(
                    // ... (no results message - keep as is)
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(4.0), // Reduced padding
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.6, // Slightly adjusted ratio
                          crossAxisSpacing: 4, // Smaller gap between cards
                          mainAxisSpacing: 4, // Smaller gap between rows
                        ),
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      return BookCard(book: filteredBooks[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
