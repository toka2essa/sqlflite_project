class Quote {
  int? id;
  String text;
  String author;
  bool isFavorite;
  final String dateTime;
  final String title;

  Quote({
    this.id,
    required this.text,
    required this.author,
    this.isFavorite = false,
    required this.dateTime,
    required this.title,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'text': text,
      'author': author,
      'dateTime': dateTime,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory Quote.fromMap(Map<String, dynamic> map) {
    return Quote(
      id: map['id'],
      title: map['title'] ?? '',
      text: map['text'] ?? '',
      author: map['author'] ?? '',
      dateTime: map['dateTime'] ?? '',
      isFavorite: map['isFavorite'] == 1,
    );
  }
}