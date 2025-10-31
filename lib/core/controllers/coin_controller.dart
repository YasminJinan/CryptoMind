import 'package:get/get.dart';
import 'package:yourcryptomind/core/models/coin_model.dart';
import 'package:yourcryptomind/core/services/coin_service.dart';

class CoinController extends GetxController {
  final CoinService _coinService = CoinService();

  // observable data 
  var coins = <CoinModel>[].obs;
  var trendingCoins = <CoinModel>[].obs;
  var isLoading = false.obs;
  var isTrendingLoading = false.obs;
  var errorMessage = ''.obs;

  // currency toggle
  var currentCurrency = 'USD'.obs;
  final double usdToIdrRate = 16000; // bisa ubah ke rate API nanti

  // fetch top coins 
  Future<void> fetchCoins() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      coins.value = await _coinService.fetchTopCoins();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // fetch trending coins 
  Future<void> fetchTrendingCoins() async {
    try {
      isTrendingLoading.value = true;
      errorMessage.value = '';
      trendingCoins.value = await _coinService.fetchTrendingCoins();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isTrendingLoading.value = false;
    }
  }

  void toggleCurrency(String currency) {
    currentCurrency.value = currency;
  }

  double convertPrice(double usdPrice) {
    if (currentCurrency.value == 'IDR') {
      return usdPrice * usdToIdrRate;
    }
    return usdPrice;
  }

  @override
  void onInit() {
    super.onInit();
    fetchCoins();
    fetchTrendingCoins();
  }
}
