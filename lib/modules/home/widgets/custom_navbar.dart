import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yourcryptomind/core/controllers/theme_controller.dart';
import 'package:yourcryptomind/core/utils/theme.dart';

class CustomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavbar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final isDarkMode = themeController.isDarkMode.value;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode 
         ? Colors.black.withOpacity(0.7)
            : Colors.white.withOpacity(0.8),

            border: Border(
              top: BorderSide(
                color: isDarkMode
                ? AppColors.primary.withOpacity(0.3)
                : Colors.grey.withOpacity(0.2),
            width: 1,
              )
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, -4),
              )
            ]
      ),

      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
         children: [
          _buildNavItem(Icons.newspaper_rounded, "News", 0, context),
          _buildNavItem(Icons.currency_bitcoin_rounded, "Coins", 1, context),
          _buildNavItem(Icons.bookmark_rounded, "Saved", 2, context),
          _buildNavItem(Icons.person_rounded, "Profile", 3, context),
        ],
      ),
    );
  }
  Widget _buildNavItem(IconData icon, String label, int index, BuildContext context) {
    final bool isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap (index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        decoration: BoxDecoration(
          color: isActive
           ? const Color(0xFF1A1A1A)
              : Colors.transparent,

              borderRadius: BorderRadius.circular(10),
              boxShadow: isActive
              ? [
                BoxShadow(
                  color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.4),
                    blurRadius: 12,
                    spreadRadius: 1,
                )
              ]
              : [],    
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive
              ? AppColors.primary
                  : Colors.grey.shade500,
              size: isActive ? 20 : 25,
            ),
            SizedBox(height: 3,),
            Text(
              label,
              style: TextStyle(
                color: isActive
                 ? AppColors.primary
                 : Colors.grey.shade400,
                 fontSize: 12,
                 fontFamily: 'SpaceGrotesk',
                 fontWeight:
                    isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            )
          ],
        ),

      ),
    );
  }
}