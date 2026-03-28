class Quote {
  final String text;
  final String author;

  Quote({required this.text, required this.author});

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['q'] ?? 'Unknown',
      author: json['a'] ?? 'Anonymous',
    );
  }

  Map<String, String> toJson() => {'q': text, 'a': author};
}
