import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/coin_controller.dart';
import 'package:yourcryptomind/core/models/coin_model.dart';
import 'package:yourcryptomind/core/controllers/bookmark_controller.dart';

class CoinCard extends StatefulWidget {
  final CoinModel coin;
  final VoidCallback? onTap;

  const CoinCard({super.key, required this.coin, this.onTap});

  @override
  State<CoinCard> createState() => _CoinCardState();
}

class _CoinCardState extends State<CoinCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final bookmarkController = Get.find<BookmarkController>();
    final coinController = Get.find<CoinController>();

    final priceChange = widget.coin.percentChange24h;
    final isUp = priceChange >= 0;
    final color = isUp ? const Color(0xFF00FF88) : const Color(0xFFFF3C8E);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF121416),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _isHovering
                ? color.withOpacity(0.4)
                : Colors.white.withOpacity(0.08),
            width: _isHovering ? 1.8 : 1.0,
          ),
          boxShadow: _isHovering
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  )
                ],
        ),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === TOP ROW ===
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Coin Logo
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(
                      'https://cryptoicon-api.vercel.app/api/icon/${widget.coin.symbol.toLowerCase()}',
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.currency_bitcoin,
                              color: Colors.grey, size: 36),
                    ),
                  ),
                  const SizedBox(width: 14),

                  // Name & Symbol
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.coin.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SpaceGrotesk',
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          widget.coin.symbol.toUpperCase(),
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // === ICON SAVE ===
                  Obx(() {
                    final isBookmarked =
                        bookmarkController.isCoinBookmarked(widget.coin);
                    return IconButton(
                      onPressed: () {
                        bookmarkController.toggleCoin(widget.coin);
                        final snackText = isBookmarked
                            ? 'Removed from bookmarks'
                            : 'Saved to bookmarks';
                        Get.snackbar(
                          'Bookmark',
                          snackText,
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.black87,
                          colorText: Colors.white,
                          margin: const EdgeInsets.all(12),
                          duration: const Duration(seconds: 2),
                        );
                      },
                      icon: Icon(
                        isBookmarked
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_outline_rounded,
                        color: isBookmarked
                            ? const Color(0xFF00FF88)
                            : Colors.white60,
                        size: 24,
                      ),
                    );
                  }),
                ],
              ),

              const SizedBox(height: 10),

              // === PRICE & CHANGE ===
              Obx(() {
                final convertedPrice =
                    coinController.convertPrice(widget.coin.priceUsd);
                final isUSD = coinController.currentCurrency.value == 'USD';
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isUSD
                          ? '\$${convertedPrice.toStringAsFixed(3)}'
                          : 'Rp${convertedPrice.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'SpaceGrotesk',
                      ),
                    ),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 250),
                      style: TextStyle(
                        color: color,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                      child: Text(
                          '${isUp ? '+' : ''}${priceChange.toStringAsFixed(2)}%'),
                    ),
                  ],
                );
              }),

              const SizedBox(height: 16),

              // === ANIMATED LINE ===
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
                height: 2,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(_isHovering ? 0.9 : 0.5),
                      Colors.transparent,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // === BOTTOM INFO ===
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoItem("Market Cap",
                      "\$${_formatNumber(widget.coin.marketCapUsd)}B"),
                  _buildInfoItem("Volume 24h",
                      "\$${_formatNumber(widget.coin.volume24hUsd)}B"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatNumber(double number) {
    if (number >= 1e12) {
      return (number / 1e12).toStringAsFixed(2);
    } else if (number >= 1e9) {
      return (number / 1e9).toStringAsFixed(2);
    } else if (number >= 1e6) {
      return (number / 1e6).toStringAsFixed(2);
    } else {
      return number.toStringAsFixed(2);
    }
  }
}
