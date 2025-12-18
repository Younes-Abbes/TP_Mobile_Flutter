import '../models/quote.dart';
import '../services/quote_api_service.dart';

class QuoteRepository {
  final QuoteApiService _apiService = QuoteApiService();

  Future<Quote> getRandomQuote() async {
    return await _apiService.getRandomQuote();
  }

  Future<List<Quote>> getAllQuotes() async {
    return await _apiService.getAllQuotes();
  }

  Future<Quote> getTodayQuote() async {
    return await _apiService.getTodayQuote();
  }
}
