import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/models/article_data.dart';
import 'package:news_app/models/source_data.dart';
import 'package:news_app/network/api_constants.dart';
import 'package:news_app/network/end_point.dart';

abstract class ApiServices {
  static Future<List<SourceData>> getAllSources(String categoryId) async {
    try {
      Map<String, dynamic>? queryParameters = {
        'apiKey': ApiConstants.apiKey,
        'category': categoryId,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoint.sources, queryParameters),
      );

      List<SourceData> sourcesList = [];

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (var element in data['sources']) {
          var dataObject = SourceData.fromJson(element);
          sourcesList.add(dataObject);
        }
      }

      return sourcesList;
    } catch (error) {
      throw Exception();
    }
  }

  static Future<List<ArticleData>> getAllArticles(String sourceId) async {
    try {
      Map<String, dynamic>? queryParameters = {
        'apiKey': ApiConstants.apiKey,
        'category': sourceId,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoint.topHeadLines, queryParameters),
      );

      List<ArticleData> articalsList = [];

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        for (var element in data['articles']) {
          var dataObject = ArticleData.fromJson(element);
          articalsList.add(dataObject);
        }
      }

      return articalsList;
    } catch (error) {
      throw Exception();
    }
  }
}
