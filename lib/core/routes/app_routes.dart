// ignore_for_file: constant_identifier_names

part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const SPLASH = _Paths.SPLASH;
  static const HOME = _Paths.HOME;
  static const COIN_DETAIL = _Paths.COIN_DETAIL;
  static const NEWS_DETAIL = _Paths.NEWS_DETAIL;
  static const BOOKMARK = _Paths.BOOKMARK;
  static const COIN = _Paths.COIN;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const HOME = '/home';
  static const COIN_DETAIL = '/coin-detail';
  static const NEWS_DETAIL = '/news-detail';
  static const BOOKMARK = '/bookmark';
  static const COIN = '/coin';
}
