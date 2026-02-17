import 'package:dio/dio.dart';
import 'package:news_app/data/articlesModel.dart';

class ApiService {
  final _dio = Dio();
  final String _apiKey = '00d61c16a7a34b00b0c21056a1f8f3af';
  final String _baseUrl = 'https://newsapi.org/v2';

  Future<dynamic> getEverything() async {
    try {
      final response = await _dio.get(
        '$_baseUrl/everything',
        queryParameters: {
          'q': ' bitcoin',
          'apiKey': _apiKey,
        },
      );
      return ArticlesList.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to fetch articles: ${e.message}');
    }
  }

  Future<ArticlesList> getNewsByCategory(String category) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/top-headlines',
        queryParameters: {
          'category': category.toLowerCase(),
          'country': 'us',
          'apiKey': _apiKey,
        },
      );
      return ArticlesList.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to fetch $category news: ${e.message}');
    }
  }
}