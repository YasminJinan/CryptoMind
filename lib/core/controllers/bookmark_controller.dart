
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:yourcryptomind/core/models/coin_model.dart';
import 'package:yourcryptomind/core/models/news_model.dart';

class BookmarkController extends GetxController {
  final storage = GetStorage();
  var bookmarkedNews = <NewsArticle>[].obs;
  var bookmarkedCoins = <CoinModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBookmarks();
  }

  void loadBookmarks() {
    final newsData = storage.read<List>('bookmarkedNews') ?? [];
    final coinData = storage.read<List>('bookmarkedCoins') ?? [];

    bookmarkedNews.assignAll(newsData.map((e) => NewsArticle.fromJson(e)).toList());
    bookmarkedCoins.assignAll(coinData.map((e) => CoinModel.fromJson(e)).toList());
  }

  void toggleNews(NewsArticle news) {
    if (bookmarkedNews.any((n) => n.url == news.url)) {
      bookmarkedNews.removeWhere((n) => n.url == news.url);
    } else {
      bookmarkedNews.add(news);
    }
    storage.write('bookmarkedNews', bookmarkedNews.map((e) => e.toJson()).toList());
  }

  void toggleCoin(CoinModel coin) {
    if (bookmarkedCoins.any((c) => c.id == coin.id)) {
      bookmarkedCoins.removeWhere((c) => c.id == coin.id);
    } else {
      bookmarkedCoins.add(coin);
    }
    storage.write('bookmarkedCoins', bookmarkedCoins.map((e) => e.toJson()).toList());
  }

  bool isNewsBookmarked(NewsArticle news) =>
      bookmarkedNews.any((n) => n.url == news.url);

  bool isCoinBookmarked(CoinModel coin) =>
      bookmarkedCoins.any((c) => c.id == coin.id);
}
