import 'newsModel.dart';

class ArticlesList {
  final List<Article> articles;

  ArticlesList({required this.articles});

  factory ArticlesList.fromJson(Map<String, dynamic> json) {
    return ArticlesList(
      articles: (json['articles'] as List<dynamic>)
          .map((item) => Article.fromJson(item))
          .toList(),
    );
  }
}