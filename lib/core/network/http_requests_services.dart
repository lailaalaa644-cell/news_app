import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/core/network/api_constant.dart';
import 'package:news_app/core/network/api_end_point.dart';
import 'package:news_app/features/home/data/models/article_data.dart';
import 'package:news_app/features/home/data/models/source_data.dart';

abstract class HttpRequestsServices {
  static Future<List<SourceData>> getAllSources(String categoryID) async {
    final Map<String, dynamic>? queryParameters = {
      "apiKey": ApiConstant.apiKEY,
      "category": categoryID,
    };
    try {
      final response = await http.get(
        Uri.https(ApiConstant.baseURL, ApiEndPoint.sources, queryParameters),
      );
      List<SourceData> sources = [];
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        for (var source in data["sources"]) {
          final sourceObject = SourceData.fromJson(source);
          sources.add(sourceObject);
        }
      } else {
        print("Error ${response.statusCode}: ${response.body}");
      }
      return sources;
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<List<ArticleData>?> getAllArticles(String sourceID) async {
    final Map<String, dynamic>? queryParameters = {
      "apiKey": ApiConstant.apiKEY,
      "sources": sourceID,
    };
    try {
      final response = await http.get(
        Uri.https(ApiConstant.baseURL, ApiEndPoint.articles, queryParameters),
      );
      List<ArticleData> articles = [];
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        for (var articl in data["articles"]) {
          final articlObject = ArticleData.fromJson(articl);
          articles.add(articlObject);
        }
      } else {
        throw Exception();
      }
      return articles;
    } catch (e) {
      print(e);
    }
  }

  static Future<List<ArticleData>?> search(String q) async {
    final Map<String, dynamic>? queryParameters = {
      "apiKey": ApiConstant.apiKEY,
      "q": q,
    };
    try {
      final response = await http.get(
        Uri.https(ApiConstant.baseURL, ApiEndPoint.articles, queryParameters),
      );
      List<ArticleData> articles = [];
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        for (var articl in data["articles"]) {
          final articlObject = ArticleData.fromJson(articl);
          articles.add(articlObject);
        }
      } else {
        throw Exception();
      }
      return articles;
    } catch (e) {
      print(e);
    }
  }
}
