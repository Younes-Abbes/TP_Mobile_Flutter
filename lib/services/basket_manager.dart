import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/book.dart';
import 'database_helper.dart';

class BasketManager extends ChangeNotifier {
  static final BasketManager _instance = BasketManager._internal();
  
  factory BasketManager() {
    return _instance;
  }
  
  BasketManager._internal() {
    // Auto-load basket when instance is created
    _initBasket();
  }

  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Book> _basketItems = [];
  bool _isLoaded = false;
  Future<void>? _loadingFuture;

  List<Book> get basketItems => List.unmodifiable(_basketItems);

  int get itemCount => _basketItems.length;

  double get totalPrice {
    return _basketItems.fold(0, (sum, book) => sum + book.price);
  }

  bool get isLoaded => _isLoaded;

  // Initialize basket - called once on first access
  Future<void> _initBasket() async {
    if (!_isLoaded && _loadingFuture == null) {
      _loadingFuture = _loadBasketFromStorage();
      await _loadingFuture;
    }
  }

  // Ensure basket is loaded before operations
  Future<void> ensureLoaded() async {
    if (!_isLoaded) {
      if (_loadingFuture != null) {
        await _loadingFuture;
      } else {
        await _initBasket();
      }
    }
  }

  // Load basket from appropriate storage (SQLite for mobile, SharedPrefs for web)
  Future<void> _loadBasketFromStorage() async {
    try {
      if (kIsWeb) {
        // Use SharedPreferences for web
        final prefs = await SharedPreferences.getInstance();
        final basketJson = prefs.getString('basket_items');
        if (basketJson != null) {
          final List<dynamic> jsonList = jsonDecode(basketJson);
          _basketItems = jsonList.map((json) => Book.fromMap(json)).toList();
        }
      } else {
        // Use SQLite for mobile
        _basketItems = await _dbHelper.getBasketBooks();
      }
      _isLoaded = true;
      notifyListeners();
    } catch (e) {
      print('Error loading basket: $e');
      _basketItems = [];
      _isLoaded = true;
    }
  }

  // Save basket to appropriate storage
  Future<void> _saveBasketToStorage() async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = _basketItems.map((book) => book.toMap()).toList();
      await prefs.setString('basket_items', jsonEncode(jsonList));
    }
  }

  // Public method to reload basket
  Future<void> loadBasket() async {
    await _loadBasketFromStorage();
  }

  bool isInBasket(Book book) {
    return _basketItems.any((item) => item.name == book.name);
  }

  Future<void> addToBasket(Book book) async {
    await ensureLoaded();
    if (!isInBasket(book)) {
      _basketItems.add(book);
      if (kIsWeb) {
        await _saveBasketToStorage();
      } else {
        await _dbHelper.insertBasketBook(book);
      }
      notifyListeners();
    }
  }

  Future<void> removeFromBasket(Book book) async {
    await ensureLoaded();
    _basketItems.removeWhere((item) => item.name == book.name);
    if (kIsWeb) {
      await _saveBasketToStorage();
    } else {
      await _dbHelper.deleteBasketBook(book.name);
    }
    notifyListeners();
  }

  Future<void> clearBasket() async {
    await ensureLoaded();
    _basketItems.clear();
    if (kIsWeb) {
      await _saveBasketToStorage();
    } else {
      await _dbHelper.clearBasket();
    }
    notifyListeners();
  }

  // Purchase operation - move from basket to purchased
  Future<void> purchaseAll() async {
    await ensureLoaded();
    if (!kIsWeb) {
      for (var book in _basketItems) {
        await _dbHelper.addPurchasedBook(book);
      }
    }
    await clearBasket();
  }
}
