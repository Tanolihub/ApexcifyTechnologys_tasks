import 'package:flutter_test/flutter_test.dart';
import 'package:random_quote_generator/models/quote.dart';

void main() {
  test('Quote model should parse correctly', () {
    final json = {
      'content': 'Hello World',
      'author': 'Test Author',
      'tags': ['Test']
    };
    final quote = Quote.fromJson(json);
    expect(quote.text, 'Hello World');
    expect(quote.author, 'Test Author');
    expect(quote.category, 'Test');
  });

  test('Quote fallback should return valid quote', () {
    final quote = Quote.fallback();
    expect(quote.text.isNotEmpty, true);
    expect(quote.author.isNotEmpty, true);
  });
}
