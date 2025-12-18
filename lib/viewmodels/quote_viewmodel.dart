import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../repositories/quote_repository.dart';

class QuoteViewModel extends ChangeNotifier {
  final QuoteRepository _repository = QuoteRepository();
  
  List<Quote> _quotes = [];
  bool _isLoading = false;
  String? _error;

  List<Quote> get quotes => _quotes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Get top 10 quotes sorted by author
  List<Quote> get top10QuotesByAuthor {
    final sortedQuotes = List<Quote>.from(_quotes);
    sortedQuotes.sort((a, b) => a.author.compareTo(b.author));
    return sortedQuotes.take(10).toList();
  }

  Future<void> fetchAllQuotes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _quotes = await _repository.getAllQuotes();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Quote> fetchRandomQuote() async {
    return await _repository.getRandomQuote();
  }

  Future<Quote> fetchTodayQuote() async {
    return await _repository.getTodayQuote();
  }
}
