import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';

enum WorkStatus { done, inProgress, pending }

class WorkItemCard extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final WorkStatus status;

  const WorkItemCard({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.status,
  });

  Color getStatusColor() {
    switch (status) {
      case WorkStatus.done:
        return AppColors.success;
      case WorkStatus.inProgress:
        return AppColors.accent;
      case WorkStatus.pending:
        return AppColors.gray;
    }
  }

  IconData getStatusIcon() {
    switch (status) {
      case WorkStatus.done:
        return Icons.check_circle;
      case WorkStatus.inProgress:
        return Icons.access_time_filled;
      case WorkStatus.pending:
        return Icons.play_arrow_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getStatusColor();

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Color.fromARGB(255, 239, 239, 239), // #f1f5f9
          width: 2,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Text Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.dark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColors.gray,
                  ),
                ),
              ],
            ),
          ),

          // Right Price + Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Icon(getStatusIcon(), color: color, size: 18),
            ],
          ),
        ],
      ),
    );
  }
}
