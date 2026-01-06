class NewsArt {

  String imgurl;
  String newsHead;
  String newsDescription;
  String newsContent;
  String newsUrl;



  NewsArt({
    required this.imgurl,
    required this.newsHead,
    required this.newsDescription,
    required this.newsContent,
    required this.newsUrl,
  });



  static NewsArt fromAPItoapp(Map<String, dynamic> article) {
    return NewsArt(imgurl: article["urlToImage"] ?? "https://static.vecteezy.com/system/resources/previews/010/586/354/large_2x/breaking-news-background-business-or-technology-template-breaking-news-text-on-dark-blue-with-earth-and-world-map-background-tv-news-show-broadcast-design-vector.jpg",
     newsHead: article["title"] ?? "--",
      newsDescription: article["description"] ?? "--",
       newsContent: article["content"] ?? "--",
       newsUrl: article["url"] ?? "https://news.google.com/home?hl=en-IN&gl=IN&ceid=IN:en",
       );
  }
}