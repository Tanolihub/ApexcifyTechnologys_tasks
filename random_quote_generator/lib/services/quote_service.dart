import '../models/quote.dart';
import 'local_quotes.dart';

class QuoteService {
  List<Quote> getAllQuotes() {
    return LocalQuotes.seed;
  }
}
