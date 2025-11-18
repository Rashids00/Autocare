import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';

enum WorkStatus { done, percentage, queue }

class WorkChecklistCard extends StatelessWidget {
  final String title;
  final String description;
  final WorkStatus status;
  final double? percent;

  const WorkChecklistCard({
    super.key,
    required this.title,
    required this.description,
    required this.status,
    this.percent,
  });

  Color getStatusColor() {
    switch (status) {
      case WorkStatus.done:
        return AppColors.success;
      case WorkStatus.percentage:
        return AppColors.accent;
      case WorkStatus.queue:
        return AppColors.gray;
    }
  }

  IconData getStatusIcon() {
    switch (status) {
      case WorkStatus.done:
        return Icons.check_circle;
      case WorkStatus.percentage:
        return Icons.access_time_filled;
      case WorkStatus.queue:
        return Icons.hourglass_bottom;
    }
  }

  String getStatusText() {
    switch (status) {
      case WorkStatus.done:
        return "Done";
      case WorkStatus.percentage:
        return "${percent?.toStringAsFixed(0) ?? 0}%";
      case WorkStatus.queue:
        return "Queue";
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color statusColor = getStatusColor();
    final IconData icon = getStatusIcon();
    final String statusText = getStatusText();

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor.withOpacity(0.2), width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon Circle
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: statusColor, size: 20),
          ),

          const SizedBox(width: 12),

          // Title + Description
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: statusColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              statusText,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
