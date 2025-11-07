import 'package:dio/dio.dart';
import 'package:foot_delevery/models/article.dart';

class Newservice {
  final Dio dio;

  Newservice({required this.dio});

  Future<List<Article>> getNewdata({required String category}) async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=eca54dab0b31453da7db351f501ba114&category=$category',
    );

    Map<String, dynamic> jsoncode = response.data;

    List<dynamic> article = jsoncode['articles'];

    List<Article> articlelist = [];
    for (var articles in article) {
      Article art = Article.fromJsom(articles);
      articlelist.add(art);
    }
    print(articlelist);
    return articlelist;
  }
}
