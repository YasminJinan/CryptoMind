import 'package:cached_network_image/cached_network_image.dart';
import 'package:yourcryptomind/core/models/coin_model.dart';
import 'package:yourcryptomind/core/utils/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

class CoinDetailScreen extends StatelessWidget {
  final CoinModel coin = Get.arguments as CoinModel;

  CoinDetailScreen({super.key});

  String _formatNumber(double number) {
    final formatter = NumberFormat.compact(locale: 'en_US');
    return formatter.format(number);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          coin.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {
              Share.share(
                'Check out ${coin.name} (${coin.symbol.toUpperCase()}) on CryptoMind!',
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CachedNetworkImage(
              imageUrl: coin.image ?? '',
              height: 90,
              width: 90,
              placeholder: (_, __) =>
                  const CircularProgressIndicator(color: Colors.white24),
              errorWidget: (_, __, ___) =>
                  const Icon(Icons.currency_bitcoin, color: Colors.white54, size: 70),
            ),
            const SizedBox(height: 16),
            Text(
              '${coin.name} (${coin.symbol.toUpperCase()})',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${coin.priceUsd.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w400,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: (coin.percentChange24h) >= 0
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${coin.percentChange24h.toStringAsFixed(2)}%',
                style: TextStyle(
                  color: (coin.percentChange24h) >= 0
                      ? Colors.greenAccent
                      : Colors.redAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(
                      "Market Cap", "\$${_formatNumber(coin.marketCapUsd)}"),
                  _buildInfoRow(
                      "24h Volume", "\$${_formatNumber(coin.volume24hUsd)}"),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Data from CoinPaprika API",
              style: TextStyle(color: Colors.white38, fontSize: 12),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white54, fontSize: 14)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
