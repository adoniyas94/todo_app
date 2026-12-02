import 'package:flutter/material.dart';
import '../theme/app_palette.dart';

class FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final AppPalette palette;
  final VoidCallback onTap;

  const FilterPill({
    super.key,
    required this.label,
    required this.isSelected,
    required this.palette,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          // blue when selected, light when not
          color: isSelected ? p.primary : p.badgeBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : p.textMuted,
          ),
        ),
      ),
    );
  }
}
