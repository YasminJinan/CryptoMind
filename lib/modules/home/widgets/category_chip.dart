import 'package:flutter/material.dart';
import 'package:yourcryptomind/core/utils/theme.dart';

class CategoryChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<CategoryChip> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final bool active = widget.isSelected;
    final Color baseColor = active ? AppColors.primary : const Color(0xFF1E1E1E);
    final Color borderColor = active
        ? AppColors.primary
        : _isHovering
            ? AppColors.primary.withOpacity(0.6)
            : Colors.grey.withOpacity(0.2);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: baseColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: borderColor,
              width: _isHovering ? 1.8 : 1,
            ),
            boxShadow: _isHovering
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 2),
                    )
                  ]
                : active
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        )
                      ]
                    : [],
          ),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: active
                    ? Colors.black
                    : _isHovering
                        ? Colors.white
                        : Colors.white70,
                fontWeight:
                    active || _isHovering ? FontWeight.w600 : FontWeight.normal,
                fontSize: 14,
                letterSpacing: 0.2,
              ),
              child: Text(widget.label),
            ),
          ),
        ),
      ),
    );
  }
}
