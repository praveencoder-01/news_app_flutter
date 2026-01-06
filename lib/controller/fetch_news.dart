// https://newsapi.org/v2/top-headlines?country=us&apiKey=7bfa2cabcc234367912879670e296777

import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart';
import 'package:news_app/models/news_art.dart';

class FetchNews {
  // static List<String> sourcesId = [
  //   "abc-news",
  //   "bbc-news",
  //   "bbc-sport",
  //   "business-insider",
  //   "entertainment-weekly",
  //   "financial-post",
  //   "google-news-in",
  //   "medical-news-today",
  //   "news24",
  //   "the-hindu",
  //   "time",
  // ];

  static Future<NewsArt> fetchNews() async {
    final random = Random();
    // var sourceId = sourcesId[random.nextInt(sourcesId.length)];
    // print(sourceId);

    Response response = await get(
      Uri.parse(
        "https://newsapi.org/v2/everything?q=india&apiKey=7bfa2cabcc234367912879670e296777",
      ),
    );

    Map bodyData = jsonDecode(response.body);
    List articles = bodyData["articles"];
    print(articles);

    final newRandom = Random();
    var myArticle = articles[random.nextInt(articles.length)];
    print(myArticle);

    return NewsArt.fromAPItoapp(myArticle);
  }
}
