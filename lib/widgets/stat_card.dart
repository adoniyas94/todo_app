import 'package:flutter/material.dart';
import '../theme/app_palette.dart';

class StatCard extends StatelessWidget {
  final String value;
  final String label;
  final AppPalette palette;

  const StatCard({
    super.key,
    required this.value,
    required this.label,
    required this.palette,
  });

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: p.cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: p.cardBorder),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: p.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 11, color: p.textMuted)),
          ],
        ),
      ),
    );
  }
}
