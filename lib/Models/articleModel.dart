// ignore_for_file: file_names

class Article {
  final String? image;
  final String title;
  final String? subtitle;
  Article({required this.image, required this.title, required this.subtitle});

  factory Article.jsonData(json) {
    return Article(
        image: json['urlToImage'],
        title: json['title'],
        subtitle: json['description']);
  }
}
