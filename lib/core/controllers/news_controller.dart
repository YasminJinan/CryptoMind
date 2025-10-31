import 'package:get/get.dart';
import 'package:yourcryptomind/core/models/news_model.dart';
import 'package:yourcryptomind/core/services/news_service.dart';
import 'package:yourcryptomind/core/utils/constants.dart';

class NewsController extends GetxController {
  final RxInt currentIndex = 0.obs;


  final RxBool isLoading = false.obs;
  final RxList<NewsArticle> newsList = <NewsArticle>[].obs;
  final RxString errorMessage = ''.obs;

  List<String> get categories => Constants.newsCategories;
  final RxString selectedCategory = Constants.newsCategories.first.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCryptoNews();
  }

  void selectCategory(String category) {
    if (selectedCategory.value == category) return; 
    selectedCategory.value = category;
    searchNews(category);
  }

  Future<void> fetchCryptoNews() async {
    try {

      isLoading.value = true;
      errorMessage.value = '';
      final articles = await NewsService().fetchCryptoNews();

      if (articles.isEmpty) {
        errorMessage.value = 'No news found for now.';
      } else {
        newsList.assignAll(articles);
      }
    } catch (e) {
      errorMessage.value = 'Failed to fetch news. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchNews(String query) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final articles = await NewsService().searchCryptoNews(query: query);

      if (articles.isEmpty) {
        errorMessage.value = 'No results found for "$query".';
      } else {
        newsList.assignAll(articles);
      }
    } catch (e) {
      errorMessage.value = 'Error searching news. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
