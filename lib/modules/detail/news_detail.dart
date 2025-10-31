import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:yourcryptomind/core/models/news_model.dart';

class NewsDetailScreen extends StatelessWidget {
  final NewsArticle article = Get.arguments as NewsArticle;

  NewsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final publishedAt = article.publishedAt != null
        ? timeago.format(DateTime.parse(article.publishedAt!))
        : '';

    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === IMAGE HEADER ===
              Stack(
                children: [
                  Hero(
                    tag: article.urlToImage ?? article.title ?? '',
                    child: CachedNetworkImage(
                      imageUrl: article.urlToImage ?? '',
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 250,
                        color: Colors.grey.shade800,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 250,
                        color: Colors.grey.shade900,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          color: Colors.grey,
                          size: 50,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 250,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: IconButton(
                      onPressed: _shareArticle,
                      icon: const Icon(Icons.share_rounded,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),

              // === CONTENT ===
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SOURCE TAG
                    if (article.source?.name != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.greenAccent.withOpacity(0.6)),
                        ),
                        child: Text(
                          article.source!.name!,
                          style: const TextStyle(
                            color: Colors.greenAccent,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),

                    const SizedBox(height: 12),

                    // INFO BAR
                    Row(
                      children: [
                        Text(
                          "CryptoNews",
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.circle, size: 4, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Text(
                          publishedAt,
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // TITLE
                    Text(
                      article.title ?? "No Title",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // DESCRIPTION + CONTENT
                    Text(
                      "${article.description ?? ''}\n\n${article.content ?? ''}",
                      style: TextStyle(
                        color: Colors.grey.shade300,
                        fontSize: 16,
                        height: 1.7,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // READ FULL ARTICLE BUTTON
                    if (article.url != null)
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: _openInBrowser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.greenAccent.withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            side: const BorderSide(
                              color: Colors.greenAccent,
                              width: 1,
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 14),
                          ),
                          icon: const Icon(Icons.open_in_new_rounded,
                              color: Colors.greenAccent),
                          label: const Text(
                            "Read Full Article",
                            style: TextStyle(
                              color: Colors.greenAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // === SHARE ===
  void _shareArticle() {
    if (article.url != null) {
      Share.share(
        '${article.title ?? 'Check out this news'}\n\n${article.url!}',
        subject: article.title,
      );
    }
  }

  // === OPEN IN BROWSER ===
  void _openInBrowser() async {
    if (article.url != null) {
      final Uri url = Uri.parse(article.url!);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        Get.snackbar('Error', "Couldn't open link");
      }
    }
  }
}
