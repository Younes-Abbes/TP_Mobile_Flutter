import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/quote.dart';

class QuoteApiService {
  // Use CORS proxy for web, direct API for mobile
  static String get _baseUrl => kIsWeb 
      ? 'https://api.allorigins.win/raw?url=https://zenquotes.io/api'
      : 'https://zenquotes.io/api';

  // Fallback quotes in case API fails
  static final List<Quote> _fallbackQuotes = [
    Quote(text: 'The only way to do great work is to love what you do.', author: 'Steve Jobs'),
    Quote(text: 'Innovation distinguishes between a leader and a follower.', author: 'Steve Jobs'),
    Quote(text: 'Life is what happens when you\'re busy making other plans.', author: 'John Lennon'),
    Quote(text: 'The future belongs to those who believe in the beauty of their dreams.', author: 'Eleanor Roosevelt'),
    Quote(text: 'It is during our darkest moments that we must focus to see the light.', author: 'Aristotle'),
    Quote(text: 'The only impossible journey is the one you never begin.', author: 'Tony Robbins'),
    Quote(text: 'In this life we cannot do great things. We can only do small things with great love.', author: 'Mother Teresa'),
    Quote(text: 'Success is not final, failure is not fatal: it is the courage to continue that counts.', author: 'Winston Churchill'),
    Quote(text: 'Believe you can and you\'re halfway there.', author: 'Theodore Roosevelt'),
    Quote(text: 'The best time to plant a tree was 20 years ago. The second best time is now.', author: 'Chinese Proverb'),
  ];

  // Fetch random quote (TP4)
  Future<Quote> getRandomQuote() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/random'));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        if (jsonData.isNotEmpty) {
          return Quote.fromJson(jsonData[0]);
        }
      }
      // Return fallback on error
      return _fallbackQuotes[0];
    } catch (e) {
      // Return fallback quote on error
      return _fallbackQuotes[0];
    }
  }

  // Fetch all quotes (TP5)
  Future<List<Quote>> getAllQuotes() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/quotes'));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((json) => Quote.fromJson(json)).toList();
      }
      // Return fallback quotes on error
      return _fallbackQuotes;
    } catch (e) {
      // Return fallback quotes on error (useful for web CORS issues)
      return _fallbackQuotes;
    }
  }

  // Fetch today's quote
  Future<Quote> getTodayQuote() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/today'));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        if (jsonData.isNotEmpty) {
          return Quote.fromJson(jsonData[0]);
        }
      }
      return _fallbackQuotes[0];
    } catch (e) {
      return _fallbackQuotes[0];
    }
  }
}
