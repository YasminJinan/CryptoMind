import 'package:flutter_dotenv/flutter_dotenv.dart';

class Constants {
  // api newsAPI untuk beritya crypto
  static const String baseUrl = 'https://newsapi.org/v2';


      // GEt API Key from env variables
  static String get apikey => dotenv.env['API_KEY'] ?? '';


  // list of endpoints 
  static const String topHeadlines = '/top-headlines';
  static const String everything = '/everything';


  //default parameters
  static String defaultCountry = 'us';
  static String defaultCurrentcy = 'usd';

  // crypto specific categories
  static List<String> newsCategories = [
    'crypto',
    'blockchain',
    'bitcoin',
    'defi',
    'nft',
    'metaverse',
    'web3',
  ];

    // app info
  static const String appName = 'CryptoMind';
  static const String appVersion = '1.0.0';
  static const String developer = 'Siti Yasmin Jinan Chumaira';
  static const String tagline = 'Stay Ahead of the Market';
}
