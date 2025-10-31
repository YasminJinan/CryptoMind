import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:yourcryptomind/core/models/coin_model.dart';

class CoinService {
  static const String _baseUrl = 'https://api.coinpaprika.com/v1';

  // top coins
  Future<List<CoinModel>> fetchTopCoins({int limit = 50}) async {
    final uri = Uri.parse('$_baseUrl/tickers');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.take(limit).map((json) => CoinModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load top coins from CoinPaprika');
    }
  }

  // fetch trending coins (pakai top 10 by market cap)
  Future<List<CoinModel>> fetchTrendingCoins() async {
    try {
      final uri = Uri.parse('$_baseUrl/tickers');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final List<dynamic> topCoins = data.take(10).toList();
        return topCoins.map((json) => CoinModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load trending coins');
      }
    } catch (e) {
      throw Exception('Error fetching trending coins');
    }
  }

  // fetch coin detail
  Future<CoinModel?> fetchCoinDetail(String id) async {
    try {
      final uri = Uri.parse('$_baseUrl/tickers/$id');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return CoinModel.fromJson(data);
      } else {
        throw Exception('Failed to load coin detail');
      }
    } catch (e) {
      throw Exception('Error fetching coin detail');
    }
  }
}
