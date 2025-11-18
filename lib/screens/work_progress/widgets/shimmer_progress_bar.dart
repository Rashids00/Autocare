import 'package:autocare_client/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerProgressBar extends StatelessWidget {
  final double percentage;

  const ShimmerProgressBar({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    final progressValue = percentage.clamp(0, 100) / 100;

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Stack(
        children: [
          // Background bar
          Container(
            height: 8,
            color: Colors.grey.withOpacity(0.2),
          ),

          // Filled progress bar
          LayoutBuilder(
            builder: (context, constraints) {
              final filledWidth = constraints.maxWidth * progressValue;

              return Stack(
                children: [
                  // Static filled background
                  Container(
                    width: filledWidth,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),

                  // Shimmer effect on top of filled progress
                  Shimmer.fromColors(
                    baseColor: AppColors.primaryLight,
                    highlightColor: Colors.white.withOpacity(0.4),
                    period: const Duration(seconds: 1),
                    child: Container(
                      width: filledWidth,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
