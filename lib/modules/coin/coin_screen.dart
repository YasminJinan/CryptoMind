import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/coin_controller.dart';
import 'package:yourcryptomind/core/utils/theme.dart';
import 'package:yourcryptomind/modules/coin/coin_card.dart';
import 'package:yourcryptomind/modules/coin/widget/coin_card_loadingshimmer.dart';
import 'package:yourcryptomind/modules/home/widgets/custom_navbar.dart';
class CoinScreen extends GetView<CoinController> {
  const CoinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0C0E),
      bottomNavigationBar: CustomNavbar(
        currentIndex: 1,
       onTap: (index) {
       if (index == 0) Get.offAllNamed('/home');       // News
       if (index == 1) Get.offAllNamed('/coin');       // Coins
       if (index == 2) Get.offAllNamed('/bookmark');   // Saved
},
      ),
      body: SafeArea(
        child: Obx(() {
          final coins = controller.coins;
          final isLoading = controller.isLoading.value;

          // cari top gainer & top loser
          final sortedCoins = [...coins];
          sortedCoins.sort((a, b) => b.percentChange24h.compareTo(a.percentChange24h));
          final topGainer = sortedCoins.isNotEmpty ? sortedCoins.first : null;
          final topLoser = sortedCoins.isNotEmpty ? sortedCoins.last : null;

          return RefreshIndicator(
            onRefresh: controller.fetchCoins,
            color: AppColors.primary,
            backgroundColor: const Color(0xFF0B0C0E),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              children: [
                const Text(
                  "Live Prices",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Real-time cryptocurrency data",
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),

                // toogle currency
               Obx(() {
  final isUSD = controller.currentCurrency.value == 'USD';
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Expanded( 
        child: GestureDetector(
          onTap: () => controller.toggleCurrency('USD'),
          child: _currencyButton("\$ USD", isUSD),
        ),
      ),
      const SizedBox(width: 8),
      Expanded( 
        child: GestureDetector(
          onTap: () => controller.toggleCurrency('IDR'),
          child: _currencyButton("Rp IDR", !isUSD),
        ),
      ),
    ],
  );
}),

           SizedBox(height: 16),

                //top gainer and looser
                if (topGainer != null && topLoser != null)
                  Row(
                    children: [
                      Expanded(child: _buildTopCard(topGainer, true)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildTopCard(topLoser, false)),
                    ],
                  ),

                const SizedBox(height: 24),

                // daftar coin
                if (isLoading)
                  const CoinCardShimmer()
                else if (coins.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("No coins available.",
                          style: TextStyle(color: Colors.grey)),
                    ),
                  )
                else
                  ...coins.map((coin) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CoinCard(
                          coin: coin,
                          onTap: () => Get.toNamed('/coin-detail', arguments: coin),
                        ),
                      )),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _currencyButton(String label, bool selected) {
  return Container(
    decoration: BoxDecoration(
      color: selected ? AppColors.primary : const Color(0xFF1A1A1A),
      borderRadius: BorderRadius.circular(16),
    ),
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
    alignment: Alignment.center,
    child: Text(
      label,
      style: TextStyle(
        color: selected ? Colors.black : Colors.white70,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
    ),
  );
}
  }

  Widget _buildTopCard(coin, bool isGainer) {
    final color = isGainer ? AppColors.primary : Colors.redAccent;
    final emoji = isGainer ? "" : "";
    final title = isGainer ? "Top Gainer" : "Top Loser";
    final bgColor = isGainer ? const Color(0xFF0D2A1D) : const Color(0xFF2B121C);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 16)),
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            coin.symbol.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          Text(
            "${isGainer ? '+' : ''}${coin.percentChange24h.toStringAsFixed(2)}%",
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

