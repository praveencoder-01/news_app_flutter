import 'package:flutter/material.dart';
import 'package:news_app/detail_view.dart';

class NewsContainer extends StatelessWidget {
  final String imgurl;
  final String newsHead;
  final String newsContent;
  final String newsDescription;
  final String newsUrl;

  const NewsContainer({
    super.key,
    required this.imgurl,
    required this.newsHead,
    required this.newsContent,
    required this.newsDescription,
    required this.newsUrl,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height,
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imgurl,
            height: 400,
            width: MediaQuery.sizeOf(context).width,
            fit: BoxFit.cover,
          ),

          Container(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    newsHead.length > 90 ? newsHead.substring(0, 90) : newsHead,
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 23),
                  ),

                  SizedBox(height: 15),
                  Text(
                    newsDescription,
                    style: TextStyle(fontSize: 12, color: Colors.black38),
                  ),

                  SizedBox(height: 15),
                  Text(
                    newsContent != "--"
                        ? newsContent.length > 250
                              ? newsContent.substring(0, 250)
                              : "${newsContent.toString().substring(0, newsContent.length - 15)}..."
                        : newsContent,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DetailViewScreen(newsUrl: newsUrl),
                      ),
                    );
                  },
                  child: Text("Read more"),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
