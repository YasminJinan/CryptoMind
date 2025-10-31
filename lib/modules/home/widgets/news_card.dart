import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:yourcryptomind/core/models/news_model.dart';import 'package:yourcryptomind/core/controllers/bookmark_controller.dart';

class NewsCard extends StatefulWidget {
  final NewsArticle article;
  final VoidCallback onTap;

  const NewsCard({
    super.key,
    required this.article,
    required this.onTap,
  });

  @override
  State<NewsCard> createState() => _NewsCardState();
}

class _NewsCardState extends State<NewsCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bookmarkController = Get.find<BookmarkController>();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.identity()..scale(_isHovered ? 1.02 : 1.0),
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF101010), Color(0xFF181A1F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? Colors.cyanAccent.withOpacity(0.2)
                  : Colors.black.withOpacity(0.2),
              blurRadius: _isHovered ? 20 : 10,
              spreadRadius: 1,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            width: 1.2,
            color: _isHovered
                ? Colors.cyanAccent.withOpacity(0.6)
                : Colors.white12,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: widget.onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // image with gradient overlay
              if (widget.article.urlToImage != null)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius:
                           BorderRadius.vertical(top: Radius.circular(18)),
                      child: CachedNetworkImage(
                        imageUrl: widget.article.urlToImage!,
                        height: 190,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: 190,
                          color: Colors.grey.shade900,
                          child: Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.cyanAccent),
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          height: 190,
                          color: Colors.black26,
                          child: const Center(
                            child: Icon(Icons.broken_image_rounded,
                                color: Colors.grey, size: 40),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 190,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(18)),
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.05),
                            Colors.black.withOpacity(0.4),
                            Colors.black.withOpacity(0.7),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    //Bookmark Button
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Obx(() {
                        final isBookmarked = bookmarkController
                            .isNewsBookmarked(widget.article);
                        return InkWell(
                          onTap: () =>
                              bookmarkController.toggleNews(widget.article),
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                              boxShadow: [
                                if (isBookmarked)
                                  BoxShadow(
                                    color: Colors.cyanAccent.withOpacity(0.6),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                              ],
                            ),
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              isBookmarked
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              color: isBookmarked
                                  ? Colors.cyanAccent
                                  : Colors.white,
                              size: 24,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),

              // 🔹 Content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Source & Time
                    Row(
                      children: [
                        if (widget.article.source?.name != null)
                          Text(
                            widget.article.source!.name!.toUpperCase(),
                            style: const TextStyle(
                              fontFamily: 'SpaceGrotesk',
                              color: Colors.cyanAccent,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        const Spacer(),
                        if (widget.article.publishedAt != null)
                          Text(
                            timeago.format(
                                DateTime.parse(widget.article.publishedAt!)),
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Title
                    Text(
                      widget.article.title ?? '',
                      style: const TextStyle(
                        fontFamily: 'SpaceGrotesk',
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 8),

                    // Description
                    if (widget.article.description != null)
                      Text(
                        widget.article.description!,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 13,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                    const SizedBox(height: 16),

                    // Read More
                    Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Read More',
                            style: TextStyle(
                              color: Colors.cyanAccent.withOpacity(0.9),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: Colors.cyanAccent.withOpacity(0.9)),
                        ],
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
}
