import 'package:flutter/material.dart';
import 'package:yourcryptomind/core/utils/theme.dart';

class LoadingShimmer extends StatefulWidget {
  const LoadingShimmer({super.key});

  @override
  State<LoadingShimmer> createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<LoadingShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Durasi 1.8 detik biar lembut banget
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Function shimmer gradient
  Gradient _buildShimmerGradient(double value) {
    return LinearGradient(
      begin: Alignment(-1 + value * 2, 0),
      end: Alignment(1 + value * 2, 0),
      colors: [
        AppColors.divider.withOpacity(0.2),
        const Color.fromARGB(255, 15, 23, 33).withOpacity(0.1),
        AppColors.divider.withOpacity(0.2),
      ],
      stops: const [0.1, 0.3, 0.9],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final gradient = _buildShimmerGradient(_controller.value);

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          physics: const BouncingScrollPhysics(),
          itemCount: 5,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              color: AppColors.textSecondary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius:  BorderRadius.vertical(
                          top: Radius.circular(12)),
                      gradient: gradient,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 100,
                          height: 12,
                          decoration: BoxDecoration(
                            gradient: gradient,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                         SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          height: 16,
                          decoration: BoxDecoration(
                            gradient: gradient,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                         SizedBox(height: 8),
                        Container(
                          height: 16,
                          width: MediaQuery.of(context).size.width * 0.7,
                          decoration: BoxDecoration(
                            gradient: gradient,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                         SizedBox(height: 12),
                        // 📝 Subtitle shimmer
                        Container(
                          width: double.infinity,
                          height: 14,
                          decoration: BoxDecoration(
                            gradient: gradient,
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.5,
                          height: 14,
                          decoration: BoxDecoration(
                            gradient: gradient,
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
