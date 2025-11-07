//import 'package:flutter/foundation.dart';

class Article {
  final String? img;
  final String title;
  final String? subtitle;
  Article({required this.img, required this.subtitle, required this.title});

  factory Article.fromJsom(json) {
    return Article(
      img: json['urlToImage'],
      title: json['title'],
      subtitle: json['description'],
    );
  }
}
