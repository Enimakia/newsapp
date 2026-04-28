import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String _baseUrl = 'https://newsapi.org/v2';
  static const String _apiKey = 'bb34c3a12f72455a9f47385d2c552e5c';

  Future<List<Article>> fetchTopHeadlines() async {
    try {
      final url = '$_baseUrl/top-headlines?country=us&apiKey=$_apiKey';

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articles = data['articles'];

        return articles.map((article) => Article.fromJson(article)).toList();
      } else {
        throw Exception(
          'HTTP Error: ${response.statusCode} - ${response.body}',
        );
      }
    } on SocketException {
      throw Exception(
        'Network error: Unable to connect to the server. Please check your internet connection.',
      );
    } on TimeoutException {
      throw Exception('Request timeout: The server took too long to respond.');
    } catch (e) {
      throw Exception('Failed to fetch news: $e');
    }
  }

  Future<List<Article>> fetchNewsByCategory(
    String category, {
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final url =
          '$_baseUrl/top-headlines?country=us&category=$category&apiKey=$_apiKey&page=$page&pageSize=$pageSize';

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articles = data['articles'];

        return articles.map((article) => Article.fromJson(article)).toList();
      } else {
        throw Exception(
          'HTTP Error: ${response.statusCode} - ${response.body}',
        );
      }
    } on SocketException {
      throw Exception(
        'Network error: Unable to connect to the server. Please check your internet connection.',
      );
    } on TimeoutException {
      throw Exception('Request timeout: The server took too long to respond.');
    } catch (e) {
      throw Exception('Failed to fetch news: $e');
    }
  }
}
