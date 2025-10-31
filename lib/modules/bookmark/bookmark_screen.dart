import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/bookmark_controller.dart';
import 'package:yourcryptomind/core/utils/theme.dart';
import 'package:yourcryptomind/modules/coin/coin_card.dart';
import 'package:yourcryptomind/modules/home/widgets/custom_navbar.dart';
import 'package:yourcryptomind/modules/home/widgets/news_card.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  Widget _emptyState(String message, IconData icon) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.08),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Icon(icon, color: AppColors.primary, size: 64),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Let's add some favorites to your collection!",
              style: TextStyle(
                color: Colors.white38,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookmarkController>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          toolbarHeight: 80,
          title: const Text(
            'My Bookmarks',
            style: TextStyle(
              color: Colors.white,
              
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              fontSize: 23,
              
            ),
          ),
        
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(54),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                splashFactory: NoSplash.splashFactory,
                overlayColor:
                    WidgetStateProperty.all(Colors.transparent),
                indicator: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                indicatorPadding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                labelColor: Colors.black,
                unselectedLabelColor: Colors.white70,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                tabs: const [
                  Tab(text: "News"),
                  Tab(text: "Coins"),
                ],
              ),
            ),
          ),
        ),

        // ✨ BODY
        body: TabBarView(
          children: [
            // 📰 NEWS BOOKMARK
            Obx(() {
              if (controller.bookmarkedNews.isEmpty) {
                return _emptyState(
                    "No bookmarked news yet", Icons.chrome_reader_mode_rounded);
              }

              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                itemCount: controller.bookmarkedNews.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (_, i) => TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Duration(milliseconds: 400 + (i * 100)),
                  builder: (_, value, child) => Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Hero(
                      tag: 'news_${controller.bookmarkedNews[i].title}',
                      child: NewsCard(
                        article: controller.bookmarkedNews[i],
                        onTap: () => Get.toNamed('/news-detail',
                            arguments: controller.bookmarkedNews[i]),
                      ),
                    ),
                  ),
                ),
              );
            }),

            // 💰 COINS BOOKMARK
            Obx(() {
              if (controller.bookmarkedCoins.isEmpty) {
                return _emptyState(
                    "No bookmarked coins yet 💰", Icons.currency_bitcoin_rounded);
              }

              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                itemCount: controller.bookmarkedCoins.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (_, i) => TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Duration(milliseconds: 400 + (i * 80)),
                  builder: (_, value, child) => Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.08),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: CoinCard(
                      coin: controller.bookmarkedCoins[i],
                      onTap: () => Get.toNamed('/coin-detail',
                          arguments: controller.bookmarkedCoins[i]),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),

        // 🧭 Custom Navbar
        bottomNavigationBar: CustomNavbar(
          currentIndex: 2, // posisi Bookmark
          onTap: (index) {
            if (index == 0) Get.offAllNamed('/home');
            if (index == 1) Get.offAllNamed('/coin');
            if (index == 2) return; // stay here
            if (index == 3) Get.offAllNamed('/profile');
          },
        ),
      ),
    );
  }
}
