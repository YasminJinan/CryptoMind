import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/bookmark_controller.dart';
import 'package:yourcryptomind/core/controllers/coin_controller.dart';
import 'package:yourcryptomind/core/controllers/news_controller.dart';
import 'package:yourcryptomind/core/controllers/theme_controller.dart';

class AppBindings implements Bindings {
  @override
  void dependencies(){
    Get.lazyPut<NewsController>(() => NewsController());
    Get.put<ThemeController>(ThemeController(), permanent: true);
    Get.put<CoinController>(CoinController(), permanent: true);
    Get.put<BookmarkController>(BookmarkController(), permanent: true);
    // permanent: true itu biar dia ga ke hapus dari memori
    // jadi controller ini bakal selalu ada selama aplikasi di buka
    // jadi ini tuh buat ngasih tau getx kalo controller ini bakal di pake terus
  }
}