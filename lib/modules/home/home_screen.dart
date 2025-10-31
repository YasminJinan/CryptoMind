import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/news_controller.dart';
import 'package:yourcryptomind/core/routes/app_pages.dart';
import 'package:yourcryptomind/core/utils/theme.dart';
import 'package:yourcryptomind/modules/home/widgets/custom_navbar.dart';
import 'package:yourcryptomind/modules/home/widgets/loading_shimmer.dart';
import 'package:yourcryptomind/modules/home/widgets/news_card.dart';
import 'package:yourcryptomind/modules/home/widgets/category_chip.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsController controller = Get.find<NewsController>();
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header sectiob
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "CryptoMind",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Stay updated with the latest trends",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // search bar
                 Container(
                  height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white12,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                     SizedBox(width: 12),
                     Icon(Icons.search_rounded, color: Colors.white60, size: 22),
                     SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                        decoration: const InputDecoration(
                          hintText: "Search news...",
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                        textInputAction: TextInputAction.search,
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            controller.searchNews(value);
                          }
                        },
                      ),
                    ),
                    Container(
                      height: 36,
                      width: 36,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.filter_list_rounded,
                            color: Colors.white70, size: 20),
                        padding: EdgeInsets.zero,
                        onPressed: () {
                        },
                      ),
                    ),
                  ],
                ),
              ),

                  const SizedBox(height: 16),

                  // cateory chips
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.categories.length,
                      itemBuilder: (context, index) {
                        final category = controller.categories[index];
                        return Obx(() {
                          final isSelected =
                              controller.selectedCategory.value == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: CategoryChip(
                              label: category.capitalize ?? category,
                              isSelected: isSelected,
                              onTap: () {
                                if (!isSelected) {
                                  controller.selectCategory(category);
                                }
                              },
                            ),
                          );
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // news list section
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: LoadingShimmer());
                }

                if (controller.errorMessage.isNotEmpty) {
                  return _buildErrorWidget(controller);
                }

                if (controller.newsList.isEmpty) {
                  return _buildEmptyWidget();
                }

                return RefreshIndicator(
                  onRefresh: controller.fetchCryptoNews,
                  color: AppColors.primary,
                  backgroundColor: AppColors.accent,
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    itemCount: controller.newsList.length,
                    itemBuilder: (context, index) {
                      final article = controller.newsList[index];
                      return NewsCard(
                        article: article,
                        onTap: () => Get.toNamed(
                          Routes.NEWS_DETAIL,
                          arguments: article,
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),

      // bottom navbar
      bottomNavigationBar: Obx(
        () => CustomNavbar(
          currentIndex: controller.currentIndex.value,
          onTap: (index) {
            controller.currentIndex.value = index;
            if (index == 0) {
              Get.offAllNamed(Routes.HOME);
            } else if (index == 1) {
              Get.offAllNamed(Routes.COIN);
            } else if (index == 2) {
              Get.offAllNamed(Routes.BOOKMARK);
            }
          },
        ),
      ),
    );
  }

  Widget _buildEmptyWidget() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.newspaper, color: Colors.grey, size: 64),
          SizedBox(height: 12),
          Text("No news found", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(NewsController controller) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.redAccent),
          const SizedBox(height: 16),
          Text(
            controller.errorMessage.value,
            style: const TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: controller.fetchCryptoNews,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.black,
            ),
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }
}
