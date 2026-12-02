import 'package:flutter/material.dart';
import '../theme/app_palette.dart';

class ProgressCard extends StatelessWidget {
  final double progress; // a number from 0.0 to 1.0
  final AppPalette palette;

  const ProgressCard({
    super.key,
    required this.progress,
    required this.palette,
  });

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'OVERALL PROGRESS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: p.textMain,
                ),
              ),
              // 0.5 becomes "50%"
              Text(
                '${(progress * 100).round()}%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: p.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: p.screenBg,
              valueColor: AlwaysStoppedAnimation<Color>(p.primary),
            ),
          ),
        ],
      ),
    );
  }
}
