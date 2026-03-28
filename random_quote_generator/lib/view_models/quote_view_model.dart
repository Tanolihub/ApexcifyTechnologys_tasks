import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';

class QuoteViewModel extends ChangeNotifier {
  final QuoteService _service = QuoteService();
  
  late List<Quote> _quotes;
  Quote? _currentQuote;
  
  // Keep isLoading for UI compatibility, even if it's always false now
  bool get isLoading => false;

  Quote? get quote => _currentQuote;

  QuoteViewModel() {
    _quotes = _service.getAllQuotes();
    fetchNextQuote();
  }

  void fetchNextQuote() {
    if (_quotes.isNotEmpty) {
      _currentQuote = _quotes[Random().nextInt(_quotes.length)];
      notifyListeners();
      
      // Haptic feedback for a premium feel
      HapticFeedback.mediumImpact();
    }
  }

  Future<void> copyToClipboard() async {
    if (_currentQuote != null) {
      await Clipboard.setData(ClipboardData(text: '"${_currentQuote!.text}" - ${_currentQuote!.author}'));
      HapticFeedback.selectionClick();
    }
  }
}
