class QuoteModel {
  int? id;
  String? quote;
  String? author;

  QuoteModel({required this.id, required this.quote, required this.author});

  factory QuoteModel.fromMap(Map<String, dynamic> map) {
    return QuoteModel(
      id: map['id'],
      quote: map['quote'],
      author: map['author'],
    );
  }
}
