import 'package:flutter/material.dart';
import 'package:news_app/controller/fetch_news.dart';
import 'package:news_app/models/news_art.dart';
import 'package:news_app/widget/news_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();

  List<NewsArt> newsList = [];
  Set<String> seenUrls = {};
  bool isLoading = false;

  // 🔹 Fetch ONE news and add to list
  Future<void> getNews() async {
    if (isLoading) return;
    isLoading = true;

    NewsArt newArt;
    int attempts = 0;

    do {
      newArt = await FetchNews.fetchNews();
      attempts++;
    } while (seenUrls.contains(newArt.newsUrl) && attempts < 5);

    seenUrls.add(newArt.newsUrl);

    setState(() {
      newsList.add(newArt);
    });

    isLoading = false;
  }

  // 🔹 Load at least 2 news so PageView can scroll
  Future<void> loadInitialNews() async {
    await getNews();
    await getNews();
  }

  @override
  void initState() {
    super.initState();
    loadInitialNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: newsList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              itemCount: newsList.length,
              onPageChanged: (index) {
                // load next news when reaching last page
                if (index == newsList.length - 1) {
                  getNews();
                }
              },
              itemBuilder: (context, index) {
                return AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    double scale = 1.0;
                    double opacity = 1.0;

                    if (_pageController.position.haveDimensions) {
                      final pageOffset =
                          _pageController.page! - index;

                      scale =
                          (1 - pageOffset.abs() * 0.2).clamp(0.85, 1.0);
                      opacity =
                          (1 - pageOffset.abs() * 0.4).clamp(0.6, 1.0);
                    }

                    return Transform.scale(
                      scale: scale,
                      child: Opacity(
                        opacity: opacity,
                        child: child,
                      ),
                    );
                  },
                  child: NewsContainer(
                    imgurl: newsList[index].imgurl,
                    newsDescription:
                        newsList[index].newsDescription,
                    newsContent: newsList[index].newsContent,
                    newsHead: newsList[index].newsHead,
                    newsUrl: newsList[index].newsUrl,
                  ),
                );
              },
            ),
    );
  }
}
