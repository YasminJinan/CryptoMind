
import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/news_controller.dart';
import 'package:yourcryptomind/modules/bookmark/bookmark_screen.dart';
import 'package:yourcryptomind/modules/coin/coin_screen.dart';
import 'package:yourcryptomind/modules/detail/coin_detail.dart';
import 'package:yourcryptomind/modules/detail/news_detail.dart';
import 'package:yourcryptomind/modules/home/home_screen.dart';
import 'package:yourcryptomind/modules/splash_screen.dart';


part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashScreen(),
      transition: Transition.fadeIn
    ),
    GetPage(
      name: Routes.HOME,
      page: () =>  HomeScreen(),
      binding: BindingsBuilder(() {    
      Get.put(NewsController());
      }),
    ),
     GetPage(
      name: _Paths.COIN,
      page: () => CoinScreen(),
      transition: Transition.circularReveal
    ),
    GetPage(
      name: _Paths.COIN_DETAIL,
      page: () => CoinDetailScreen(),
      transition: Transition.fadeIn
    ),
    GetPage(
      name: _Paths.NEWS_DETAIL,
      page: () => NewsDetailScreen(),
      transition: Transition.fadeIn
    ),
    GetPage(
      name: _Paths.BOOKMARK,
      page: () => BookmarkScreen(),
      transition: Transition.fadeIn
    ),

  ];
}
