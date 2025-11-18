
import 'package:autocare_client/screens/work_progress/widgets/shimmer_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';
import 'package:autocare_client/widgets/section_title.dart'; // Make sure this path is correct

class OverallProgressCard extends StatelessWidget {
  final double percentage; 

  const OverallProgressCard({
    super.key,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.05),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: "Overall Progress"),
          const SizedBox(height: 16),

          // Row with label and percentage
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Completion Status',
                style: TextStyle(
                  color: const Color.fromRGBO(100, 116, 139, 1).withOpacity(0.5),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${percentage.toStringAsFixed(0)}%',
                style: const TextStyle(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          ShimmerProgressBar(percentage: 55),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
