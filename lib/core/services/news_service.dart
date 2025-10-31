import 'dart:convert';


import 'package:http/http.dart' as http;
import 'package:yourcryptomind/core/models/news_model.dart';
import 'package:yourcryptomind/core/utils/constants.dart';

class NewsService {
  static const String _baseUrl = Constants.baseUrl;
  static final String _apiKey = Constants.apikey;


  // fetch berita crypto dari berbagai category
  Future<List <NewsArticle>> fetchCryptoNews({
    String language = 'en',
    String sortBy = 'publishedAt',
    int pageSize = 20,
  }) async {
    // gabungin semua category jadi 1 query panjang 
    try {
      final String query = Constants.newsCategories.join(' OR ');
      final uri = Uri.parse('$_baseUrl${Constants.everything}').replace(
       queryParameters: {
    'q': query,
    'language': language,
    'sortBy': sortBy,
    'pageSize': pageSize.toString(),
    'apiKey': _apiKey,
   },
   );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        final List <dynamic> articles = jsonData['articles'] ??[];
        //konversi tiap article ke newsArticle 
        return articles
              .map((json) =>NewsArticle.fromJson(json))
              .toList();  
      } else {
        throw Exception(
          'Failed to load crypto news'
        );
      }
    } catch (e) {
      throw Exception(
        'Error fetching crypto news'
      );
    }
  }
  //fitur search
  Future<List<NewsArticle>> searchCryptoNews({
    required String query,
    String language = 'en',
    String sortBy = 'relevancy',
    int pageSize = 20
  }) async { 
    try {
      final uri = Uri.parse('$_baseUrl${Constants.everything}').replace(
        queryParameters: {
          'q' : query,
          'language' : language,
          'sortBy' : sortBy,
          'pageSize' :pageSize.toString(),
          'apiKey' : _apiKey
        },
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        final List <dynamic> articles = jsonData['articles'] ??[];
        return articles
              .map((json) =>NewsArticle.fromJson(json))
              .toList();  
      } else {
        throw Exception(
          'Failed to load search news'
        );
      }
    } catch (e) {
      throw Exception(
        'Error fetching search news'
      );
    }
  }

  
}