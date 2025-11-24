import 'package:flutter/material.dart';
import '../models/book.dart';
import '../data/dummy_data.dart';

class AppState extends ChangeNotifier {
  final List<Book> _allBooks = dummyBooks;
  final List<String> _favoriteBookIds = [];
  final List<String> _cartItemIds = [];
  String _searchQuery = '';

  List<Book> get allBooks => _allBooks;
  String get searchQuery => _searchQuery;
  List<Book> get filteredBooks {
    if (_searchQuery.isEmpty) {
      return _allBooks;
    }
    return _allBooks.where((book) {
      final titleLower = book.title.toLowerCase();
      final authorLower = book.author.toLowerCase();
      final searchLower = _searchQuery.toLowerCase();

      return titleLower.contains(searchQuery) ||
          authorLower.contains(searchLower);
    }).toList();
  }

  List<Book> get favoriteBooks =>
      _allBooks.where((book) => _favoriteBookIds.contains(book.id)).toList();
  List<Book> get cartItems =>
      _allBooks.where((book) => _cartItemIds.contains(book.id)).toList();

  // Search Method
  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  // Methods for Favorites
  void toggleFavorite(String bookId) {
    if (_favoriteBookIds.contains(bookId)) {
      _favoriteBookIds.remove(bookId);
    } else {
      _favoriteBookIds.add(bookId);
    }
    notifyListeners();
  }

  bool isFavorite(String bookId) {
    return _favoriteBookIds.contains(bookId);
  }

  // Methods for Cart
  void addToCart(String bookId) {
    if (!_cartItemIds.contains(bookId)) {
      _cartItemIds.add(bookId);
      notifyListeners();
    }
  }

  void removeFromCart(String bookId) {
    _cartItemIds.remove(bookId);
    notifyListeners();
  }

  double get cartTotal {
    double total = 0.0;
    for (var item in cartItems) {
      total += item.price;
    }
    return total;
  }
}
