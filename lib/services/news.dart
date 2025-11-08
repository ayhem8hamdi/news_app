// ignore_for_file: avoid_function_literals_in_foreach_calls, unnecessary_this

import 'package:dio/dio.dart';
import 'package:news_app/Models/articleModel.dart';

class News {
  String newsType;
  final dio = Dio();
  News({required this.newsType});

  Future<List<Article>> getNews() async {
    try {
      Response response = await dio.get(
          'https://newsapi.org/v2/everything?q=${this.newsType}&apiKey=8ce6faafbf74417a9f1da4e8c152a799');

      Map<String, dynamic> jsonData = response.data;
      List list = jsonData['articles'];
      List<Article> article = [];
      list.forEach((info) {
        Article art = Article.jsonData(info);
        article.add(art);
      });
      return article;
    } catch (e) {
      return [];
    }
  }
}
